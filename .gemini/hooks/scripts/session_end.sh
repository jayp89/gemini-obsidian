#!/usr/bin/env bash
# Gemini CLI SessionEnd Hook
# Check for wiki changes and prompt for hot cache update

if [ -d wiki ] && [ -d .git ]; then
  # Silence all git output to satisfy Gemini CLI hook protocol
  if git diff --name-only HEAD 2>/dev/null | grep -q '^wiki/'; then
    echo "{\"systemMessage\": \"WIKI_CHANGED: Wiki pages were modified this session. Please update wiki/hot.md with a brief summary of what changed (under 500 words).\"}"
  else
    echo "{}"
  fi
else
  echo "{}"
fi
