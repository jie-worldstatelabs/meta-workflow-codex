---
description: "Show the signed-in meta-workflow cloud identity"
allowed-tools: ["Bash"]
---

Run ONLY the script below. Do NOT call any API endpoint directly. Do NOT run curl commands yourself.

```!
P="$(cat ~/.config/meta-workflow/plugin-root 2>/dev/null)"
[[ -d "$P/scripts" ]] || P=~/.codex/plugins/meta-workflow
[[ -d "$P/scripts" ]] || P="$(ls -d ~/.codex/plugins/cache/*/meta-workflow/*/ 2>/dev/null | head -1)"
[[ -d "$P/scripts" ]] || P=~/.claude/plugins/meta-workflow
[[ -d "$P/scripts" ]] || P="$(ls -d ~/.claude/plugins/cache/*/meta-workflow/*/ 2>/dev/null | head -1)"
[[ -d "$P/scripts" ]] || { echo "meta-workflow plugin root not found" >&2; exit 1; }
bash "$P/scripts/whoami-workflow.sh"
```

Print the script output verbatim. The script is complete and authoritative — do NOT modify it, add curl calls, or suggest any changes.
