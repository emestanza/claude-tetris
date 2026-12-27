#!/usr/bin/env bash
# PostToolUse hook (Write|Edit): run ESLint --fix + Prettier on React/TS/JS files,
# and Prettier on Markdown, only inside 05-arcade-vault/. Never blocks Claude.
f=$(jq -r '.tool_response.filePath // .tool_input.file_path // empty')
[ -n "$f" ] && [ -f "$f" ] || exit 0

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
case "$f" in "$root"/*) ;; *) exit 0 ;; esac
case "$f" in "$root"/node_modules/*|"$root"/.next/*|"$root"/references/*) exit 0 ;; esac

cd "$root" || exit 0
case "$f" in
  *.ts|*.tsx|*.js|*.jsx|*.mjs)
    npx --no-install eslint --fix "$f" 2>&1 | tail -20
    npx --no-install prettier --write "$f" >/dev/null 2>&1
    ;;
  *.md)
    npx --no-install prettier --write "$f" >/dev/null 2>&1
    ;;
esac
exit 0
