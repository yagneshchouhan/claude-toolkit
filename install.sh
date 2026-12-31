#!/usr/bin/env bash
# Adds this marketplace to Claude Code and installs every plugin in it.
set -euo pipefail

MARKETPLACE_REPO="yagneshchouhan/claude-toolkit"
MARKETPLACE_NAME="yagnesh-toolkit"
PLUGINS=(ponytail egm agent-reach rea ui-ux-pro-max)

command -v claude >/dev/null 2>&1 || {
  echo "Claude Code is not installed. See https://code.claude.com/docs/en/overview" >&2
  exit 1
}

claude plugin marketplace add "$MARKETPLACE_REPO" || claude plugin marketplace update "$MARKETPLACE_NAME"

failed=()
for plugin in "${PLUGINS[@]}"; do
  claude plugin install "${plugin}@${MARKETPLACE_NAME}" || failed+=("$plugin")
done

if ((${#failed[@]})); then
  echo "Failed to install: ${failed[*]}" >&2
  exit 1
fi
echo "Done. Start a new Claude Code session to load the plugins."
