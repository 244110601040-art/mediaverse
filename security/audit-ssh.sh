#!/usr/bin/env bash
# Audit kredensial dan SSH (jalankan di server).
echo "1) ~/.aws:"
if [ -d ~/.aws ]; then ls -la ~/.aws; else echo "no ~/.aws directory"; fi
echo "2) rclone.conf:"
ls -la ~/.config/rclone/rclone.conf
echo "3) sshd:"
sudo sshd -T | grep -E "passwordauthentication|permitrootlogin"
echo "4) mount (harus ada opsi ro):"
mount | grep rclone
