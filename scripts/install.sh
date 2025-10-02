#!/bin/bash
set -e

echo "[*] Updating system..."
sudo apt update && sudo apt upgrade -y

echo "[*] Installing dependencies..."
sudo apt install -y python3 python3-pip python3-venv git

echo "[*] Creating virtual environment..."
python3 -m venv ~/opencanary-venv
source ~/opencanary-venv/bin/activate

echo "[*] Installing OpenCanary..."
pip install opencanary

echo "[*] Copying config..."
mkdir -p ~/.opencanary
cp ./configs/opencanary.json ~/.opencanary/opencanary.conf

echo "[*] Copying systemd service..."
sudo cp ./systemd/opencanary.service /etc/systemd/system/opencanary.service
sudo systemctl daemon-reload
sudo systemctl enable opencanary
sudo systemctl start opencanary

echo "[+] Installation complete. Logs: /var/tmp/opencanary.log"
