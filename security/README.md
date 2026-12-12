# Keamanan Cloud dan Tata Kelola (Member 4)

Skrip audit dan pengujian keamanan MediaVerse. Detail hasil ada di Bab 4 laporan.
Tidak ada token/kunci di folder ini; token pengujian dirahasiakan.

| File | Fungsi | Dijalankan di |
|---|---|---|
| ufw-setup.sh | Konfigurasi UFW (deny incoming, allow 22/80/443) | server |
| audit-ssh.sh | Cek ~/.aws, permission rclone.conf, SSH key-only, mount read-only | server |
| check-fail2ban.sh | Status jail sshd | server |
| test-port-8096.sh | Port Jellyfin tertutup dari luar | luar server |
| test-tls.sh | TLS 1.3/1.2 diterima, 1.1 ditolak | luar server |
| test-headers.sh | 4 header keamanan Nginx | luar server |
| test-token-isolation.sh | Akses tanpa token lewat CDN | luar server |

## Ringkasan hasil (21 Nov - 3 Des 2026)
- Cloud Firewall sg-mediaverse: inbound hanya TCP 22, 80, 443.
- SSH: password login dan root login nonaktif; rclone.conf permission 600; bucket mount read-only.
- SSL Labs: A+ (TLS 1.3 dan 1.2 saja).
- Header keamanan: 4 dari 4 setelah perbaikan Nginx (PR #4).
- Temuan terbuka: /Videos/{id}/stream?static=true masih 206 tanpa token.
