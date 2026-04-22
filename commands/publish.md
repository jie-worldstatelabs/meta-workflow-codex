---
description: "Publish a local workflow directory to the cloud workflow hub"
argument-hint: "<workflow-dir> [--name <name>] [--description <desc>] [--dry-run]"
allowed-tools: Bash, Read, Glob
---

Publish a local workflow directory to the workflow hub served by
`$META_WORKFLOW_SERVER` (default: the baked-in plugin server).

The directory must contain `workflow.json`; `readme.md` and one
`<stage>.md` per stage declared in `workflow.json` are optional but
recommended. `name` defaults to the directory's basename; `description`
is auto-derived from `readme.md`'s first non-heading line when omitted.

Arguments from the user: `$ARGUMENTS`

## Step 1: Upload the bundle

```!
P="$(cat ~/.config/meta-workflow/plugin-root 2>/dev/null)"
[[ -d "$P/scripts" ]] || P=~/.codex/plugins/meta-workflow
[[ -d "$P/scripts" ]] || P="$(ls -d ~/.codex/plugins/cache/*/meta-workflow/*/ 2>/dev/null | head -1)"
[[ -d "$P/scripts" ]] || P=~/.claude/plugins/meta-workflow
[[ -d "$P/scripts" ]] || P="$(ls -d ~/.claude/plugins/cache/*/meta-workflow/*/ 2>/dev/null | head -1)"
[[ -d "$P/scripts" ]] || { echo "meta-workflow plugin root not found" >&2; exit 1; }
bash "$P/scripts/publish-workflow.sh" $ARGUMENTS
```

The script prints the resulting Hub URL on success, plus the one-line
pull command a teammate can use from their own plugin:

```
/meta-workflow:start --workflow=cloud://<name> <task>
```

## Step 2 (optional): confirm in the browser

Open the Hub URL printed above to verify the README renders, the
state-machine graph looks right, and each stage's markdown shows up
when you click its node.
