#!/bin/bash
# UFO Deluxe Game Server with logging
cd "$(dirname "$0")"
LOGFILE="access.log"

echo "Starting UFO Deluxe server on http://localhost:8888"
echo "Game URL: http://localhost:8888/ufo-deluxe.html"
echo "Logs: $LOGFILE"
echo ""
echo "View stats anytime: ./stats.sh"

python3 -m http.server 8888 2>&1 | tee -a "$LOGFILE"
