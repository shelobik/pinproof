#!/usr/bin/env bash
# Release the pushed main branch: tag it with the VERSION of the script and push the tag.
#   ./deploy.sh [--check] [--verbose]
#   --check    verify the version, changelog and branch, change nothing
#   --verbose  accepted for a common interface; the output is always complete
# Exit codes: 0 released or already released, 1 refused, 2 usage, 3 the tag did not reach GitHub.
set -uo pipefail
mode=deploy
for arg; do
    case $arg in
        --check) mode=check ;;
        --verbose) ;;
        *) echo "Usage: $0 [--check] [--verbose]" >&2; exit 2 ;;
    esac
done
cd -- "$(dirname -- "$(readlink -f -- "$0")")" || exit 1
refuse() { echo "Not released: $*" >&2; exit 1; }
remote_ref() { git ls-remote origin "$1" | cut -f1; }

[ "$(git symbolic-ref -q --short HEAD)" = main ] || refuse "the branch must be main."
[ -z "$(git status --porcelain)" ] || refuse "commit and push the local changes first."
head=$(git rev-parse HEAD)
[ "$(remote_ref refs/heads/main)" = "$head" ] || refuse "the local main differs from GitHub. Push or pull first."
python3 -c 'compile(open("pinproof").read(), "pinproof", "exec")' && bash -n install.sh || refuse "a syntax check failed."
version=$(sed -n 's/^VERSION = "\([0-9.]*\)"$/\1/p' pinproof)
[ -n "$version" ] || refuse "VERSION was not found."
grep -q "^## $version " CHANGELOG.md || refuse "CHANGELOG.md has no entry for $version."
tag=v$version
released=$(remote_ref "refs/tags/$tag")
if [ -n "$released" ]; then
    git fetch -q origin "refs/tags/$tag:refs/tags/$tag" || refuse "the local tag $tag differs from GitHub."
    git diff --quiet "$tag" HEAD -- pinproof install.sh || refuse "the tool changed after $tag. Raise VERSION and add a changelog entry."
    echo "Already released: $tag"
    exit 0
fi
echo "To release: $tag at $(git log -1 --format='%h %s')"
if [ "$mode" = check ]; then echo "Check passed. Nothing was changed."; exit 0; fi
git tag "$tag" "$head" && git push -q origin "refs/tags/$tag"
[ "$(remote_ref "refs/tags/$tag")" = "$head" ] || { echo "FAILED: $tag is not on GitHub." >&2; exit 3; }
echo "Released $tag"
