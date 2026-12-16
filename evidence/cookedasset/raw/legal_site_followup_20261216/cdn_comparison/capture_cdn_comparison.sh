#!/data/data/com.termux/files/usr/bin/bash
set -u

OUT="evidence/cookedasset/raw/legal_site_followup_20261216/cdn_comparison"

{
  echo "CDN comparison capture"
  echo "UTC: $(date -u '+%Y-%m-%d %H:%M:%S')"
  echo
} > "$OUT/observations.txt"

for DOMAIN in cdn.cookedasset.com cdn.meowii.app; do
  {
    echo "========================================"
    echo "$DOMAIN"
    echo "========================================"

    echo
    echo "[DNS A]"
    curl -sS "https://dns.google/resolve?name=$DOMAIN&type=A"

    echo
    echo "[DNS AAAA]"
    curl -sS "https://dns.google/resolve?name=$DOMAIN&type=AAAA"

    echo
    echo "[HTTP HEAD]"
    curl -sS -I -L --max-time 20 \
      -w '\nFinal URL: %{url_effective}\nHTTP status: %{http_code}\nRemote IP: %{remote_ip}\n' \
      "https://$DOMAIN/"

    echo
  } >> "$OUT/observations.txt" 2>&1
done

sha256sum "$OUT/observations.txt" > "$OUT/SHA256SUMS"

cat "$OUT/observations.txt"
echo
echo "Capture hashes:"
cat "$OUT/SHA256SUMS"
