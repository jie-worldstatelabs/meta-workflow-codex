---
description: "Pause the active dev workflow loop without clearing state — resume later with /meta-workflow:continue"
argument-hint: "[--session <id>]  (omit to interrupt this session's own workflow)"
allowed-tools: ["Bash"]
---

Pause the dev workflow at the current stage, preserving all state for resumption.

- **No arguments**: interrupts the workflow owned by THIS session (resolved via PPID / cwd cache).
- **`--session <id>`**: interrupts a specific cloud session — useful when you want to pause a workflow that's running in another Codex or Claude window or on another machine.

```!
P="$(cat ~/.config/meta-workflow/plugin-root 2>/dev/null)"
[[ -d "$P/scripts" ]] || P=~/.codex/plugins/meta-workflow
[[ -d "$P/scripts" ]] || P="$(ls -d ~/.codex/plugins/cache/*/meta-workflow/*/ 2>/dev/null | head -1)"
[[ -d "$P/scripts" ]] || P=~/.claude/plugins/meta-workflow
[[ -d "$P/scripts" ]] || P="$(ls -d ~/.claude/plugins/cache/*/meta-workflow/*/ 2>/dev/null | head -1)"
[[ -d "$P/scripts" ]] || { echo "meta-workflow plugin root not found" >&2; exit 1; }
bash "$P/scripts/interrupt-workflow.sh" $ARGUMENTS
```
