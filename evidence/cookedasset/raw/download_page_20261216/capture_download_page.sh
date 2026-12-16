#!/data/data/com.termux/files/usr/bin/bash
set -u

OUT="evidence/cookedasset/raw/download_page_20261216"
URL="https://meowii.app/download"

date -u +"Capture time: %Y-%m-%dT%H:%M:%SZ" \
  | tee "$OUT/capture_time.txt"

curl -sS -L \
  --max-time 30 \
  -D "$OUT/response_headers.txt" \
  -o "$OUT/page.html" \
  -w 'HTTP status: %{http_code}\nFinal URL: %{url_effective}\nContent type: %{content_type}\n' \
  "$URL" | tee "$OUT/request_summary.txt"

printf '\nPage title:\n'
grep -oiE '<title[^>]*>[^<]*</title>' "$OUT/page.html" | head -5

printf '\nDownload-related links:\n'
python - "$OUT/page.html" <<'PY'
import sys
from html.parser import HTMLParser
from urllib.parse import urljoin

class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.links = []

    def handle_starttag(self, tag, attrs):
        if tag != "a":
            return
        attrs = dict(attrs)
        href = attrs.get("href")
        if href:
            self.links.append((urljoin("https://meowii.app/download", href),
                               attrs.get("aria-label", ""),
                               attrs.get("download", "")))

p = Links()
with open(sys.argv[1], encoding="utf-8", errors="replace") as f:
    p.feed(f.read())

for url, label, download in p.links:
    print(f"URL: {url}")
    if label:
        print(f"Label: {label}")
    if download:
        print(f"Download attribute: {download}")
    print()
PY

printf '\nFile hash:\n'
sha256sum "$OUT/page.html"
