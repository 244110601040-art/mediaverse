#!/usr/bin/env bash
# Cek status Fail2ban untuk jail sshd (jalankan di server).
sudo fail2ban-client status
sudo fail2ban-client status sshd
