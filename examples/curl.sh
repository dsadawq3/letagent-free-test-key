#!/usr/bin/env bash
set -euo pipefail
KEY="${LETAGENT_API_KEY:-la_8UD3EkQVj1hnaRbgXEMlra86n7HCqHMOJVp8RxRAemI}"
curl -s https://api.letagent.net/v1/chat/completions \
  -H "Authorization: Bearer $KEY" \
  -H "Content-Type: application/json" \
  -d '{"model":"deepseek-v4.1-flash-1214","messages":[{"role":"user","content":"Say hi in one word"}]}'
echo
