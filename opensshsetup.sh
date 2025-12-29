#!/bin/bash
set -e

echo "===== Updating system ====="
sudo apt update -y

echo "===== Installing OpenSSH Server & Client ====="
sudo apt install -y openssh-server openssh-client

echo "===== Enabling SSH service ====="
sudo systemctl enable ssh
sudo systemctl start ssh

echo "===== Configuring Firewall (UFW) ====="
if command -v ufw >/dev/null 2>&1; then
    sudo ufw allow ssh
    sudo ufw reload
else
    echo "UFW not installed, skipping firewall config"
fi

echo "===== SSH Status ====="
sudo systemctl status ssh --no-pager

echo "===== SSH Listening Ports ====="
ss -tulnp | grep ssh || true

echo "✅ OpenSSH installation completed successfully"


---------------------------------------
Manual Steps 
sudo nano /etc/ssh/sshd_config

Port 22
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
MaxAuthTries 3

sudo systemctl restart ssh













