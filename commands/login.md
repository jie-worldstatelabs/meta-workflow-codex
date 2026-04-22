---
description: "Sign in to the meta-workflow cloud server"
allowed-tools: ["Bash"]
---

Run the device-code login flow. Opens the browser, waits for approval,
and stores a bearer token at ~/.config/meta-workflow/auth.json.

Pass `--demo` to skip OAuth and sign in instantly as the shared demo
account (useful for testing).

```!
P="$(cat ~/.config/meta-workflow/plugin-root 2>/dev/null)"
[[ -d "$P/scripts" ]] || P=~/.codex/plugins/meta-workflow
[[ -d "$P/scripts" ]] || P="$(ls -d ~/.codex/plugins/cache/*/meta-workflow/*/ 2>/dev/null | head -1)"
[[ -d "$P/scripts" ]] || P=~/.claude/plugins/meta-workflow
[[ -d "$P/scripts" ]] || P="$(ls -d ~/.claude/plugins/cache/*/meta-workflow/*/ 2>/dev/null | head -1)"
[[ -d "$P/scripts" ]] || { echo "meta-workflow plugin root not found" >&2; exit 1; }
bash "$P/scripts/login-workflow.sh" $ARGUMENTS
```
