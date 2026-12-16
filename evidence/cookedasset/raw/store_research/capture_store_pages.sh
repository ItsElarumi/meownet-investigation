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

capture meta_meownet \
  "https://www.meta.com/experiences/meownet/1196298696890609/"

capture altlabvr_meownet \
  "https://www.altlabvr.com/meownet"

capture queststoredb_meownet \
  "https://queststoredb.com/game/meownet-1196298696890609/"

capture fifthscape_meownet \
  "https://5thscape.com/gameverse/meownet/"

echo
echo "===== SHA-256 MANIFEST ====="

cd "$DIR"

sha256sum *_headers.txt *_body.html *_result.txt \
  > SHA256SUMS.txt

cat SHA256SUMS.txt
