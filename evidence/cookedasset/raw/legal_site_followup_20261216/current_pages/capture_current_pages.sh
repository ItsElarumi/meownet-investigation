#!/data/data/com.termux/files/usr/bin/bash
set -u

OUT="evidence/cookedasset/raw/legal_site_followup_20261216/current_pages"
mkdir -p "$OUT"

capture() {
    NAME="$1"
    URL="$2"

    echo "Capturing: $URL"

    curl -sS -L --compressed \
        -D "$OUT/${NAME}_headers.txt" \
        -o "$OUT/${NAME}_body.html" \
        -w "HTTP: %{http_code}\nFinal URL: %{url_effective}\nBytes: %{size_download}\n" \
        "$URL" \
        > "$OUT/${NAME}_result.txt"

    cat "$OUT/${NAME}_result.txt"
    echo
}

capture current_terms "https://meowii.app/terms"
capture current_data_deletion "https://meowii.app/data-deletion"

(
    cd "$OUT"
    sha256sum \
        current_terms_headers.txt \
        current_terms_body.html \
        current_terms_result.txt \
        current_data_deletion_headers.txt \
        current_data_deletion_body.html \
        current_data_deletion_result.txt \
        > SHA256SUMS.txt
)

echo "===== CHECKSUMS ====="
cat "$OUT/SHA256SUMS.txt"
