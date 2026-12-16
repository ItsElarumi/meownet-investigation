#!/data/data/com.termux/files/usr/bin/bash

set -u

BASE="evidence/cookedasset/raw/association_timeline_20261216/wayback"
ENDPOINT="https://web.archive.org/cdx/search/cdx"

domains=(
  "cookedasset.com"
  "legal.cookedasset.com"
  "meowii.app"
  "legal.meowii.app"
)

for domain in "${domains[@]}"; do
    echo
    echo "=== $domain ==="

    curl -sS -L --get "$ENDPOINT" \
      --data-urlencode "url=$domain" \
      --data-urlencode "matchType=domain" \
      --data-urlencode "output=json" \
      --data-urlencode "fl=timestamp,original,statuscode,mimetype,digest" \
      --data-urlencode "filter=statuscode:200" \
      --data-urlencode "filter=mimetype:text/html" \
      --data-urlencode "collapse=urlkey" \
      -D "$BASE/${domain//./_}_headers.txt" \
      -o "$BASE/${domain//./_}_cdx.json" \
      -w "HTTP status: %{http_code}\n"

    echo "Saved: $BASE/${domain//./_}_cdx.json"
done
