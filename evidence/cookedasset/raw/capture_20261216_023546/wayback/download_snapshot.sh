#!/data/data/com.termux/files/usr/bin/bash

set +e

DIR="$(dirname "$0")"

URL="https://web.archive.org/web/20260603081338id_/https://legal.cookedasset.com/index.html"

echo "===== HISTORICAL SNAPSHOT ====="

curl -sS -L \
  --max-time 90 \
  --retry 2 \
  -D "$DIR/snapshot_headers.txt" \
  -o "$DIR/snapshot_original.html" \
  -w 'HTTP: %{http_code}\nFinal URL: %{url_effective}\nBytes: %{size_download}\n' \
  "$URL" > "$DIR/snapshot_result.txt" 2>&1

echo "===== STANDARD ARCHIVE REPLAY ====="

curl -sS -L \
  --max-time 90 \
  --retry 2 \
  -D "$DIR/replay_headers.txt" \
  -o "$DIR/snapshot_replay.html" \
  -w 'HTTP: %{http_code}\nFinal URL: %{url_effective}\nBytes: %{size_download}\n' \
  "https://web.archive.org/web/20260603081338/https://legal.cookedasset.com/index.html" \
  > "$DIR/replay_result.txt" 2>&1

echo "===== RESULTS ====="

cat "$DIR/snapshot_result.txt"
cat "$DIR/replay_result.txt"

echo "===== CHECKSUMS ====="

cd "$DIR"
sha256sum snapshot_headers.txt snapshot_original.html \
  snapshot_result.txt replay_headers.txt \
  snapshot_replay.html replay_result.txt \
  > snapshot_SHA256SUMS.txt

cat snapshot_SHA256SUMS.txt
