#!/bin/bash
# Commit and push wow-forever-pvp every 7 hours

REPO="$HOME/dev/WoW-Forever-PvP/wow-forever-pvp"
INTERVAL=$((7 * 60 * 60))   # 7 hours in seconds

while true; do
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Running update..."
    cd "$REPO" && git add -A && git commit -m "update" && git push
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Done. Next run in 7 hours."
    sleep "$INTERVAL"
done
