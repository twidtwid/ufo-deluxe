#!/bin/bash
# Simple stats from access log
cd "$(dirname "$0")"
LOGFILE="access.log"

if [ ! -f "$LOGFILE" ]; then
    echo "No visits yet"
    exit 0
fi

echo "=== UFO Deluxe Stats ==="
echo ""
echo "Total game loads: $(grep -c "ufo-deluxe.html" "$LOGFILE" 2>/dev/null || echo 0)"
echo "Unique IPs: $(grep "ufo-deluxe.html" "$LOGFILE" | awk "{print \$1}" | sort -u | wc -l | tr -d " ")"
echo ""
echo "Recent visitors:"
grep "ufo-deluxe.html" "$LOGFILE" | tail -5
