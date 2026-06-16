#!/bin/bash
set -e

echo "=== Starting Provisioning ==="

if [ "$EUID" -ne 0 ]; then
  echo "Error: Please run this script with sudo."
  exit 1
fi

echo "Updating packages..."
apt-get update -y
apt-get install -y ufw curl git python3

echo "Setting up business operations user..."
if ! id "infra_ops" &>/dev/null; then
    useradd -r -s /bin/false infra_ops
    echo "User 'infra_ops' created."
else
    echo "User 'infra_ops' already exists."
fi

mkdir -p /opt/infra-demo/config
mkdir -p /var/log/infra-demo

if [ -f "./config/infra-demo.env" ]; then
    cp ./config/infra-demo.env /opt/infra-demo/config/
fi

chown -R infra_ops:infra_ops /opt/infra-demo
chown -R infra_ops:infra_ops /var/log/infra-demo
chmod 750 /opt/infra-demo
chmod 750 /var/log/infra-demo

echo "Configuring UFW firewall..."
ufw allow OpenSSH
ufw allow 8080/tcp
ufw --force enable

echo "Deploying systemd units..."
if [ -f "./systemd/infra-demo.service" ]; then
    cp ./systemd/infra-demo.service /etc/systemd/system/
    systemctl daemon-reload
    systemctl enable --now infra-demo.service
fi

if [ -f "./systemd/infra-maintenance.timer" ]; then
    cp ./systemd/infra-maintenance.service /etc/systemd/system/
    cp ./systemd/infra-maintenance.timer /etc/systemd/system/
    systemctl daemon-reload
    systemctl enable --now infra-maintenance.timer
fi

echo "=== Provisioning Complete! ==="
