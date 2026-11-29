#!/bin/bash
cd "$(dirname "$0")"
echo "Inner Weather local preview: http://127.0.0.1:8765"
open "http://127.0.0.1:8765" 2>/dev/null || true
python3 -m http.server 8765 --bind 127.0.0.1
