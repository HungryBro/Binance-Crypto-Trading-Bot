# Cloud Routines Setup Guide

## Overview

This folder contains the five routine prompts for Claude Code Cloud Routines. Each routine runs on a cron schedule and performs a specific workflow for the crypto trading bot.

## Cron Schedules (Asia/Bangkok — ICT)

| Routine | File | Cron Expression | Time (ICT) |
|---------|------|-----------------|-------------|
| Morning Research | morning-research.md | `0 8 * * *` | 08:00 daily |
| Trade Execution | trade-execution.md | `0 9 * * *` | 09:00 daily |
| Midday Scan | midday-scan.md | `0 14 * * *` | 14:00 daily |
| Daily Summary | daily-summary.md | `0 20 * * *` | 20:00 daily |
| Weekly Review | weekly-review.md | `0 21 * * 0` | 21:00 Sundays |

Since crypto markets operate 24/7, all routines run every day (not just weekdays).

## Required Environment Variables

Set these on each routine's environment config (NOT in a .env file):

| Variable | Required | Description |
|----------|----------|-------------|
| `BINANCE_API_KEY` | Yes | Binance API key |
| `BINANCE_SECRET_KEY` | Yes | Binance API secret |
| `BINANCE_BASE_URL` | No | Defaults to `https://api.binance.com` |
| `OPENROUTER_API_KEY` | Yes | OpenRouter API key for research |
| `OPENROUTER_MODEL` | No | Defaults to `google/gemini-2.0-flash-001` |
| `TELEGRAM_BOT_TOKEN` | Yes | Telegram bot token from @BotFather |
| `TELEGRAM_CHAT_ID` | Yes | Your Telegram chat ID |

## Setup Steps

1. In Claude Code cloud, go to **Routines > New Routine**.
2. Name the routine (e.g., "Crypto Bot Morning Research").
3. Select your repository and branch `main`.
4. Add all environment variables listed above.
5. Toggle on **"Allow unrestricted branch pushes"**.
6. Set the cron schedule and timezone (`Asia/Bangkok`).
7. Paste the prompt from the corresponding `.md` file verbatim.
8. Save and click **"Run now"** to test.
9. Repeat for all five routines.
