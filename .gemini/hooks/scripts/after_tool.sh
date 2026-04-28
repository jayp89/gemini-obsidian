#!/usr/bin/env bash
# Gemini CLI AfterTool Hook
# Auto-commit wiki changes

# AfterTool sends JSON to stdin, but we just want to run the git command if files changed
if [ -d .git ]; then
  # Silence all git output to satisfy Gemini CLI hook protocol
  git add wiki/ .raw/ .vault-meta/ >/dev/null 2>&1
  if ! git diff --cached --quiet >/dev/null 2>&1; then
    git commit -m "wiki: auto-commit $(date '+%Y-%m-%d %H:%M')" >/dev/null 2>&1
    echo "{\"systemMessage\": \"Wiki changes auto-committed.\"}"
  else
    echo "{}"
  fi
else
  echo "{}"
fi
