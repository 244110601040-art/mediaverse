#!/usr/bin/env bash
# Uji akses TANPA token. Hasil diharapkan: 401 untuk semua jalur.
# Catatan temuan: /stream?static=true sempat mengembalikan 206 (terbuka).
# Pakai: ITEM=<id item video> ./test-token-isolation.sh
# JANGAN menulis token asli di file ini atau mengunggahnya ke GitHub.
HOST_URL="${HOST_URL:-https://mediaverse6.my.id}"
ITEM="${ITEM:?isi ITEM dulu, contoh: ITEM=abc123 ./test-token-isolation.sh}"
for p in "/Users" "/Videos/$ITEM/master.m3u8" "/Videos/$ITEM/stream?static=true"; do
  code=$(curl -s -o /dev/null -w "%{http_code}" -H "Range: bytes=0-1" "$HOST_URL$p")
  cache=$(curl -sI -H "Range: bytes=0-1" "$HOST_URL$p" | grep -i '^cf-cache-status' | tr -d '\r')
  echo "$p -> $code  $cache"
done
