#!/bin/bash

# ---------- 1. Check that the script runs as root ----------
if [ "$EUID" -ne 0 ]; then
    echo "Please run this script with sudo."
    exit 1
fi

# ---------- 2. Install UFW ----------
echo "[1/5] Installing UFW if it is not already installed..."

apt install ufw -y

# ---------- 3. Default policies ----------
echo "[2/5] Setting default policies..."
ufw default deny incoming
ufw default allow outgoing

# ---------- 4. Rules ----------
echo "[3/5] Adding rules..."
ufw allow ssh
ufw deny log http
ufw allow https
ufw deny from 203.0.113.0/24

# ---------- 5. Turn the firewall on ----------
echo "[4/5] Enabling the firewall..."
ufw --force enable
ufw logging on

# ---------- 6. Show the result ----------
echo "[5/5] Active rules:"
ufw status verbose
