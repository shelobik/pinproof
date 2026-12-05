# Current state — pinproof

Version 0.2.0 upgrades already patched tables to the telemetry script of a newer official patcher (WoVP Patcher 2.0.0, script v2.0). See the [README](../README.md) and [changelog](../CHANGELOG.md) for configuration and release history.

**Verification.** 0.2.0: fixture checks for add/update/current/refusal; 14 tables upgraded from v1 and passed `vpxtool verify`; a v2.0 table copy ran in VPX 10.8.1 Linux and wrote ENV and TICK lines (ball-in-hand and start button events not exercised). 0.1.8: six local matching checks passed, including Mass Effect with conflicting script keywords, VPS ID precedence, and the keyword fallback. 0.1.9: `rom_name_expr` checked on Corvette/Mass Effect (`cGameName`) and Playboy (`OptRom`), patched tables pass `vpxtool verify`; a live Playboy log is pending (ROM missing). Live WoVP submission still needs verification.
