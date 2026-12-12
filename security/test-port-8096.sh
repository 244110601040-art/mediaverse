#!/usr/bin/env bash
# Port 8096 harus tertutup dari luar (diharapkan timeout). Jalankan dari luar server.
curl -m 5 -sS -o /dev/null -w "%{http_code}\n" http://203.145.34.247:8096 || echo "timeout/ditolak = benar"
