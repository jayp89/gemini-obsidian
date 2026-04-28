#!/usr/bin/env bash
# Gemini CLI SessionStart Hook
# Restoration of hot cache context

if [ -f wiki/hot.md ]; then
  HOT_CONTENT=$(cat wiki/hot.md)
  # Use jq to construct the entire JSON object to ensure proper escaping
  jq -n --arg content "$HOT_CONTENT" \
    '{hookSpecificOutput: {additionalContext: ("Recent Wiki Context (hot cache):\n" + $content)}, systemMessage: "Wiki hot cache restored."}'
else
  echo "{}"
fi
