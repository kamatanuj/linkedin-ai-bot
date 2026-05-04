#!/bin/bash
# Daily AI News - OpenClaw Workflow Version
# Posts to Telegram immediately, AI generates image during heartbeat

DATE=$(date "+%Y-%m-%d")
TIME=$(date "+%H:%M")
LOG="/root/.openclaw/logs/daily-news.log"

echo "[$DATE $TIME] Starting OpenClaw workflow for daily AI news..." >> $LOG

# Step 1: Post to Telegram immediately (no approval needed)
echo "[$DATE $TIME] Posting to Telegram..." >> $LOG
bash /root/.openclaw/scripts/daily-ai-news.sh --telegram >> $LOG 2>&1

# Step 2: Generate preview for LinkedIn (no posting)
echo "[$DATE $TIME] Generating LinkedIn preview..." >> $LOG
bash /root/.openclaw/scripts/daily-ai-news.sh --preview > /tmp/linkedin-preview-$DATE.txt 2>&1

# Step 3: Signal OpenClaw to generate image via heartbeat
echo "[$DATE $TIME] Signaling OpenClaw for LinkedIn image generation..." >> $LOG
echo "LINKEDIN_PREVIEW_READY" > /tmp/linkedin-approval-needed.flag
cp /tmp/linkedin-preview-$DATE.txt /tmp/linkedin-latest-preview.txt

echo "[$DATE $TIME] Workflow complete. AI will generate image during heartbeat before cron post." >> $LOG
