#!/data/data/com.termux/files/usr/bin/bash

set -u

DIR="$(dirname "$0")"

capture() {
    NAME="$1"
    URL="$2"

    echo
    echo "===== $NAME ====="

    curl -sS -L --compressed \
      --max-time 90 \
      --retry 2 \
      -D "$DIR/${NAME}_headers.txt" \
      -o "$DIR/${NAME}_body.html" \
      -w 'HTTP: %{http_code}\nFinal URL: %{url_effective}\nBytes: %{size_download}\n' \
      "$URL" > "$DIR/${NAME}_result.txt" 2>&1

    cat "$DIR/${NAME}_result.txt"
}

capture legal_meowii_root \
  "https://legal.meowii.app/"

capture legal_meowii_privacy \
  "https://legal.meowii.app/privacy"

capture legal_meowii_privacy_html \
  "https://legal.meowii.app/privacy.html"

capture legal_meowii_terms \
  "https://legal.meowii.app/terms"

capture legal_meowii_terms_html \
  "https://legal.meowii.app/terms.html"

capture meowii_root \
  "https://meowii.app/"

capture meowii_privacy \
  "https://meowii.app/privacy"

echo
echo "===== DNS ====="

{
    date -u
    for DOMAIN in meowii.app legal.meowii.app cookedasset.com legal.cookedasset.com
    do
        echo
        echo "### $DOMAIN"
        dig @8.8.8.8 "$DOMAIN" A
        dig @8.8.8.8 "$DOMAIN" AAAA
        dig @8.8.8.8 "$DOMAIN" CNAME
    done
} > "$DIR/dns_results.txt" 2>&1

cat "$DIR/dns_results.txt"

echo
echo "===== SHA-256 MANIFEST ====="

cd "$DIR"

sha256sum *_headers.txt *_body.html *_result.txt dns_results.txt \
  > SHA256SUMS.txt

cat SHA256SUMS.txt
