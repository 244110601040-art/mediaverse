#!/usr/bin/env bash
# Cek 4 header keamanan Nginx. Pakai: ./test-headers.sh [url]
URL="${1:-https://mediaverse-origin.duckdns.org/web/index.html}"
curl -sI "$URL" | grep -iE "strict-transport-security|x-content-type-options|x-frame-options|referrer-policy"
