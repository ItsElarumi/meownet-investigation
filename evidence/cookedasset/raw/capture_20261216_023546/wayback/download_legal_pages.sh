#!/data/data/com.termux/files/usr/bin/bash

set -u

DIR="$(dirname "$0")"
BASE="https://web.archive.org/web"

download_page() {
    NAME="$1"
    PATHNAME="$2"
    TIMESTAMP="20260603081349"

    echo
    echo "===== DOWNLOADING $NAME ====="

    curl -sS -L --compressed \
      --max-time 90 \
      --retry 2 \
      -D "$DIR/${NAME}_headers.txt" \
      -o "$DIR/${NAME}_original.html" \
      -w 'HTTP: %{http_code}\nFinal URL: %{url_effective}\nBytes: %{size_download}\n' \
      "$BASE/${TIMESTAMP}id_/https://legal.cookedasset.com/${PATHNAME}" \
      > "$DIR/${NAME}_result.txt" 2>&1

    cat "$DIR/${NAME}_result.txt"
}

download_page "historical_privacy" "privacy.html"
download_page "historical_terms" "terms.html"

echo
echo "===== SHA-256 CHECKSUMS ====="

cd "$DIR"

sha256sum \
  historical_privacy_headers.txt \
  historical_privacy_original.html \
  historical_privacy_result.txt \
  historical_terms_headers.txt \
  historical_terms_original.html \
  historical_terms_result.txt \
  > historical_legal_SHA256SUMS.txt

cat historical_legal_SHA256SUMS.txt
