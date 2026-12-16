#!/data/data/com.termux/files/usr/bin/bash
set -u

BASE="https://meowii.app"
OUT="evidence/cookedasset/raw/legal_site_followup_20261216/assets"

FILES=(
  "/_next/static/chunks/app/layout-5031e6c57481cc27.js"
  "/_next/static/chunks/app/privacy/page-ba0623995fcc9a5a.js"
  "/_next/static/chunks/app/terms/page-ba0623995fcc9a5a.js"
  "/_next/static/chunks/255-73938ce8a8eac1ad.js"
  "/_next/static/chunks/4bd1b696-c023c6e3521b1417.js"
  "/_next/static/chunks/619-ba102abea3e3d0e4.js"
  "/_next/static/chunks/main-app-2ecc3bf42ae2d122.js"
  "/_next/static/chunks/webpack-0dc2bf100644d66f.js"
)

{
  echo "Capture date: $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
  echo "Base URL: $BASE"
  echo
} > "$OUT/capture_log.txt"

for URL_PATH in "${FILES[@]}"; do
  NAME="$(basename "$URL_PATH")"
  DEST="$OUT/$NAME"

  echo "Capturing: $URL_PATH"

  curl -L --fail --silent --show-error \
    --max-time 30 \
    -D "$DEST.headers.txt" \
    "$BASE$URL_PATH" \
    -o "$DEST" || {
      echo "FAILED: $URL_PATH" >> "$OUT/capture_log.txt"
      continue
    }

  {
    echo "URL: $BASE$URL_PATH"
    echo "File: $NAME"
    wc -c < "$DEST" | awk '{print "Bytes: " $1}'
    sha256sum "$DEST"
    echo
  } >> "$OUT/capture_log.txt"
done

sha256sum "$OUT"/*.js > "$OUT/SHA256SUMS"
echo
echo "Capture complete. Review capture_log.txt and SHA256SUMS."
