#!/usr/bin/env bash
# Setup UFW di server mediaverse-origin (jalankan di server, butuh sudo).
# Port 22 dibuka SEBELUM enable supaya tidak terkunci dari server sendiri.
set -euo pipefail
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable
sudo ufw status verbose
# Catatan: port yang di-publish Docker melewati UFW (iptables Docker diproses lebih dulu),
# jadi Cloud Firewall sg-mediaverse tetap kontrol utama untuk port container.
