#!/bin/bash
# SessionStart hook — caches two things that the host does NOT hand
# to the main agent's Bash-tool subprocesses, so setup/update-status
# scripts and skill instructions can find them later:
#
#   1. session_id  → the host session UUID, keyed by cwd hash
#      and by harness PPID. Used as the .meta-workflow/<session_id>/
#      directory name and as the session_id field inside state.md.
#
#   2. plugin_root → the absolute path to this plugin's install
#      directory. Host runtimes may expose plugin-root env vars to the
#      hook subprocess, but those vars are not available to the main
#      agent's Bash-tool env. Writing the resolved path to
#      ~/.config/meta-workflow/plugin-root lets SKILL.md and ad-hoc
#      scripts read it back with a single `cat` without a filesystem
#      discovery pattern.
#
# Layout (XDG-split):
#   ~/.config/meta-workflow/plugin-root            ← one-line absolute path
#   ~/.cache/meta-workflow/session-cache/cwd-<sha1-of-pwd>  ← session_id, primary key
#   ~/.cache/meta-workflow/session-cache/ppid-<PPID>        ← session_id, secondary key

set -euo pipefail

HOOK_INPUT=$(cat)
SID=$(echo "$HOOK_INPUT" | jq -r '.session_id // ""' 2>/dev/null)
[[ -z "$SID" ]] && exit 0

CACHE_DIR="${HOME}/.cache/meta-workflow/session-cache"
mkdir -p "$CACHE_DIR"

CWD_HASH=$(printf '%s' "$(pwd)" | shasum -a 1 | cut -c1-16)
echo "$SID" > "${CACHE_DIR}/cwd-${CWD_HASH}"
echo "$SID" > "${CACHE_DIR}/ppid-${PPID}"

# Plugin root pointer — refreshed on every SessionStart so the file
# always matches the current install path (useful if the plugin moves
# between marketplace version bumps).
HOOK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_ROOT_CANDIDATE="${CODEX_PLUGIN_ROOT:-${CLAUDE_PLUGIN_ROOT:-$(dirname "$HOOK_DIR")}}"
if [[ -d "$PLUGIN_ROOT_CANDIDATE/scripts" ]]; then
  mkdir -p "${HOME}/.config/meta-workflow"
  echo "$PLUGIN_ROOT_CANDIDATE" > "${HOME}/.config/meta-workflow/plugin-root"
fi

# Opportunistic GC: prune session-cache entries older than 7 days
find "$CACHE_DIR" -type f -mtime +7 -delete 2>/dev/null || true

exit 0
