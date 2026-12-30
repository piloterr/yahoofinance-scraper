#!/usr/bin/env bash
# Yahoo Finance Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/yahoofinance/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://finance.yahoo.com/markets/stocks/articles/2005-indiana-rv-maker-went-100328744.html
