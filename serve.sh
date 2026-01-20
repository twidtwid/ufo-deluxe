#!/bin/bash
# UFO Deluxe Game Server
# Serves the game on port 8888

cd "$(dirname "$0")"
echo "Starting UFO Deluxe server on http://localhost:8888"
echo "Game URL: http://localhost:8888/ufo-deluxe.html"
python3 -m http.server 8888
