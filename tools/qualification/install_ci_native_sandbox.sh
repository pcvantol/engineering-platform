#!/usr/bin/env bash
set -euo pipefail

# Installation for installed-Python qualification, not the browser toolchain.
# Runtime admission still enforces the independently qualified exact version.
qualification="${GITHUB_WORKSPACE:?}/tools/qualification/native-sandbox"
(cd "$qualification" && npm ci --ignore-scripts)
bin="$qualification/node_modules/.bin"
test "$("$bin/codex" --version)" = 'codex-cli 0.160.1'
printf '%s\n' "$bin" >> "${GITHUB_PATH:?}"
