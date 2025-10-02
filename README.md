# Opencanary Raspberry Pi Honeypot

A lightweight honeypot setup using [OpenCanary](https://github.com/thinkst/opencanary) on a Raspberry Pi, with systemd service integration for easy management.

## Features
- Runs OpenCanary as a honeypot on Raspberry Pi
- Systemd integration for auto-start on boot
- Configurable via JSON in `configs/`
- Installer script for easy setup

## Quick Start
```bash
git clone https://github.com/Yash-Goswami/opencanary-raspberrypi-honeypot.git
cd opencanary-raspberrypi-honeypot
chmod +x scripts/install.sh
./scripts/install.sh
```
Logs will be available in `/var/tmp/opencanary.log`.


