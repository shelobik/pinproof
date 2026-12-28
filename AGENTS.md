# Contributor and agent instructions

**Deploy:** a release is a version tag. Add a `CHANGELOG.md` line, raise `VERSION` and push the tag `vX.Y.Z` with every change to the tool. This repository is public.

- Read README.md and docs/CURRENT.md before changes. Consult relevant source and tests.
- Keep changes scoped, preserve standard-library-only Python compatibility and existing installation behavior.
- Preserve original table backups and official telemetry provenance. Never commit API keys, personal paths, telemetry logs or score screenshots. Use disposable fixtures for tests; do not submit real scores without explicit permission.
- Match tests to risk; documentation-only changes require review. Update CURRENT after completed work, record verification and limitations, and avoid duplicate documentation. Stage explicit paths only.
