---
description: "Cancel the active dev workflow loop (archives by default, --hard to wipe)"
allowed-tools: ["Bash"]
---

Cancel the current session's active dev workflow.

**Default behaviour**: archives the run dir to `.meta-workflow/.archive/<YYYYMMDD-HHMMSS>-<topic>-cancelled/` so all stage reports and the baseline survive as an audit trail. The dir name's `-cancelled` suffix distinguishes cancelled runs from natural replacements.

**`--hard`**: skip the archive and `rm -rf` the run dir. Use when you really don't want any artifacts left behind.

**Cloud mode**: POSTs a cancel to the server, then wipes the local shadow dir. The server keeps the audit trail on its side; nothing local is preserved.

```!
P="$(cat ~/.config/meta-workflow/plugin-root 2>/dev/null)"
[[ -d "$P/scripts" ]] || P=~/.codex/plugins/meta-workflow
[[ -d "$P/scripts" ]] || P="$(ls -d ~/.codex/plugins/cache/*/meta-workflow/*/ 2>/dev/null | head -1)"
[[ -d "$P/scripts" ]] || P=~/.claude/plugins/meta-workflow
[[ -d "$P/scripts" ]] || P="$(ls -d ~/.claude/plugins/cache/*/meta-workflow/*/ 2>/dev/null | head -1)"
[[ -d "$P/scripts" ]] || { echo "meta-workflow plugin root not found" >&2; exit 1; }
bash "$P/scripts/cancel-workflow.sh" $ARGUMENTS
```
