#!/usr/bin/env bash
# Uji versi TLS server asal. Pakai: ./test-tls.sh [host]
HOST="${1:-mediaverse-origin.duckdns.org}"
for v in tls1_3 tls1_2; do
  echo "== $v =="
  echo | openssl s_client -connect "$HOST:443" -servername "$HOST" -$v 2>&1 | grep -E "Protocol|Cipher is|alert"
done
# TLS 1.1: SECLEVEL=0 diperlukan karena OpenSSL lokal menonaktifkannya
# (tanpa ini muncul "no protocols available", bukan penolakan dari server).
echo "== tls1_1 (diharapkan ditolak server) =="
echo | openssl s_client -connect "$HOST:443" -servername "$HOST" -tls1_1 -cipher 'DEFAULT:@SECLEVEL=0' 2>&1 | grep -E "alert|Protocol"
