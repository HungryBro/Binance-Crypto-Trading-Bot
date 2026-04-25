#!/usr/bin/env bash
# Telegram Bot API Wrapper for Notifications
# Requires: TELEGRAM_BOT_TOKEN, TELEGRAM_CHAT_ID

set -e

if [[ -z "$TELEGRAM_BOT_TOKEN" || -z "$TELEGRAM_CHAT_ID" ]]; then
    echo "Warning: TELEGRAM_BOT_TOKEN or TELEGRAM_CHAT_ID not set. Logging to local file."
    echo "[$(date)] $1" >> notifications.log
    exit 0
fi

MESSAGE=$1

if [[ -z "$MESSAGE" ]]; then
    echo "Usage: $0 \"message content\""
    exit 1
fi

curl -s -X POST "https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/sendMessage" \
    -d "chat_id=$TELEGRAM_CHAT_ID" \
    -d "text=$MESSAGE" \
    -d "parse_mode=Markdown" > /dev/null
