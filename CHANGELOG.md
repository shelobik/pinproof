# Changelog

## 0.2.2 — 2026-12-10
- Fix: `submit` could not tell tables apart when the VPX file name uses `_` for spaces (`Star_Trek_The_Next_Generation_(Williams_1993)_VPW_Mod_v1.1`). Matching split names with `\w+`, which keeps `_` inside words, so the table-name check and the best-fit tiebreak found no common words and reported "several challenges match this table". File and table names are now compared as plain alphanumeric words.
- Docs: README shows `submit --challenge`/`--vps` examples and says to give the value alone (no literal `ID`); `--help` names the values `CHALLENGE_ID_OR_NAME` and `VPS_ID`.

## 0.2.1 — 2026-12-09
- Fix: `submit` no longer fails with "several challenges match this table" when generic script keywords match more challenges; it picks the one whose table name best fits the filename.
- `challenges` shows each challenge id; `--challenge` also accepts part of the challenge name; the ambiguity error lists the ids.

## 0.2.0 — 2026-12-05
- `patch` now upgrades tables that carry an older WoVP telemetry script (e.g. to the v2.0 script of WoVP Patcher 2.0), as the official patcher does; before, it skipped them.

## 0.1.9 — 2026-12-02
- Fix: `patch` logged the ROM as `norom` on tables without `cGameName` (e.g. Playboy uses `OptRom`); it now uses the variable the table assigns to `.GameName`.

## 0.1.8 — 2026-11-30
- `submit` prefers a unique table name in the VPX filename over script keywords, which can match other tables.

## 0.1.7 — 2026-11-02
- `submit` takes the screenshot before contacting WoVP (about 1 s sooner after the button press), so the display has less time to change.
- New `confirm_command`: shows you the new screenshot before sending; exit 0 sends, anything else cancels (`submit` then exits with 2).

## 0.1.6 — 2026-10-26
- `submit` keeps every screenshot it sends in `log_dir/screenshots/` (`<date>_<time>_<table>.jpg`); if the upload fails, the error prints the `--image` command to resend it.
- `logs clean` also deletes screenshots older than `keep_submitted_days`.

## 0.1.5 — 2026-10-23
- `submit -n` keeps the screenshot as `log_dir/pinproof-dryrun.png` (or `.jpg`) and prints that path; before, the printed `/tmp/…` file was already deleted.
- `submit` takes the screenshot with `batocera-screenshot --all` on Batocera (works from SSH too); `screenshot_command` is no longer needed there.

## 0.1.4 — 2026-10-21
- `pinproof logs --log-dir PATH`: list or clean logs in any folder (e.g. a table's `User` folder).

## 0.1.3 — 2026-10-20
- `install.sh` asks for the official WoVP Patcher (folder, .zip/.rar or `wovp_script.vbs`, or `--patcher PATH`) and copies the telemetry script to `~/.local/share/pinproof/`.

## 0.1.2 — 2026-10-20
- `submit` takes a screenshot of the whole desktop by default (first tool found: spectacle, grim, gnome-screenshot, scrot, maim, import); `screenshot_command` is optional.
- `install.sh` asks for the API key and checks it (`--api-key KEY` to give it without asking).

## 0.1.1 — 2026-10-20
- New `install.sh`: install and update without git (curl or wget), e.g. on Batocera.

## 0.1.0 — 2026-10-19
- First release: `patch`, `challenges`, `submit`, `logs`.
