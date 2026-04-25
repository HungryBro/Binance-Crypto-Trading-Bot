#!/usr/bin/env bash
# OpenRouter API Wrapper for Market Research
# Requires: OPENROUTER_API_KEY

set -e

if [[ -z "$OPENROUTER_API_KEY" ]]; then
    echo "Error: OPENROUTER_API_KEY not set."
    exit 1
fi

MODEL=${OPENROUTER_MODEL:-"google/gemini-2.0-flash-001"}
BASE_URL=${OPENROUTER_BASE_URL:-"https://openrouter.ai/api/v1"}

query=$1

if [[ -z "$query" ]]; then
    echo "Usage: $0 \"your research query\""
    exit 1
fi

# Escape query for JSON
escaped_query=$(echo "$query" | jq -aRs .)

curl -s -X POST "$BASE_URL/chat/completions" \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"$MODEL\",
    \"messages\": [{\"role\": \"user\", \"content\": $escaped_query}]
  }" | jq -r '.choices[0].message.content'
