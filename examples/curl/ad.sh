#!/usr/bin/env bash
# ehorses Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/ehorses/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.ehorses.com/german-sport-horse-mare-9years-17-hh-brown-dressagehorses-moritzburg/5000764.html
