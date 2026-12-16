#!/data/data/com.termux/files/usr/bin/bash

set +e

BASE="$HOME/meownet-investigation/evidence/cookedasset"
STAMP=$(date -u +%Y%m%d_%H%M%S)
OUT="$BASE/raw/capture_$STAMP"

mkdir -p "$OUT"

echo "MEOWNET INVESTIGATION — COOKED ASSET"
echo "Capture: $(date -u '+%Y-%m-%d %H:%M:%S UTC')" \
    | tee "$OUT/collection_info.txt"
echo "Device: Termux / Android" >> "$OUT/collection_info.txt"
echo "Resolver: 8.8.8.8" >> "$OUT/collection_info.txt"

capture_url() {
    NAME="$1"
    URL="$2"

    echo "Capturing: $NAME"

    curl -sS -L \
        --max-time 40 \
        --max-redirs 5 \
        -D "$OUT/${NAME}_headers.txt" \
        -o "$OUT/${NAME}_body.txt" \
        -w 'HTTP status: %{http_code}\nFinal URL: %{url_effective}\nContent type: %{content_type}\nRemote IP: %{remote_ip}\nDownloaded bytes: %{size_download}\n' \
        "$URL" > "$OUT/${NAME}_result.txt" 2>&1

    echo "Exit status: $?" >> "$OUT/${NAME}_result.txt"
}

{
    echo "===== ROOT A ====="
    dig @8.8.8.8 cookedasset.com A

    echo "===== ROOT AAAA ====="
    dig @8.8.8.8 cookedasset.com AAAA

    echo "===== ROOT HTTPS ====="
    dig @8.8.8.8 cookedasset.com HTTPS

    echo "===== ROOT NS ====="
    dig @8.8.8.8 cookedasset.com NS

    echo "===== LEGAL A ====="
    dig @8.8.8.8 legal.cookedasset.com A

    echo "===== LEGAL AAAA ====="
    dig @8.8.8.8 legal.cookedasset.com AAAA

    echo "===== LEGAL CNAME ====="
    dig @8.8.8.8 legal.cookedasset.com CNAME
} > "$OUT/dns_results.txt" 2>&1

capture_url "cookedasset_root_http" \
    "http://cookedasset.com/"

capture_url "cookedasset_root_https" \
    "https://cookedasset.com/"

capture_url "historical_legal_page" \
    "https://legal.cookedasset.com/index.html"

capture_url "altlabvr_meownet_listing" \
    "https://www.altlabvr.com/meownet"

capture_url "current_meownet_privacy" \
    "https://meowii.app/privacy"

capture_url "wayback_cdx" \
    "https://web.archive.org/cdx/search/cdx?url=legal.cookedasset.com%2Findex.html&output=json&fl=timestamp%2Coriginal%2Cstatuscode%2Cdigest&filter=statuscode%3A200"

capture_url "cookedasset_rdap" \
    "https://rdap.verisign.com/com/v1/domain/cookedasset.com"

echo "===== COLLECTION COMPLETE ====="

{
    echo "Collection directory: $OUT"
    echo "Collection timestamp: $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
    echo
    echo "Files:"
    find "$OUT" -maxdepth 1 -type f -printf '%f\n' 2>/dev/null
} > "$OUT/collection_index.txt"

(
    cd "$OUT"
    sha256sum ./* > SHA256SUMS.txt
)

echo "Evidence saved to:"
echo "$OUT"

echo
echo "===== CHECKSUMS ====="
cat "$OUT/SHA256SUMS.txt"

echo
echo "===== HTTP RESULTS ====="
for f in "$OUT"/*_result.txt; do
    echo "----- $(basename "$f") -----"
    cat "$f"
done
