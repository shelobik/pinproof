# Current state — pinproof

Version 0.1.9 fills the telemetry ROM name from the table's own `.GameName` variable when the script has no `cGameName` (0.1.8: unique table-name match first when submitting). See the [README](../README.md) and [changelog](../CHANGELOG.md) for configuration and release history.

**Verification.** Six local matching checks passed, including Mass Effect with conflicting script keywords, VPS ID precedence, and the keyword fallback. 0.1.9: `rom_name_expr` checked on Corvette/Mass Effect (`cGameName`) and Playboy (`OptRom`), patched tables pass `vpxtool verify`; a live Playboy log is pending (ROM missing). Live WoVP submission still needs verification.
