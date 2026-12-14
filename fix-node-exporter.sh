#!/bin/bash

# Ensure the script is run as root
if [ "$EUID" -ne 0 ]; then
  echo "Please run this script as root or using sudo."
  exit 1
fi

SERVICE_NAME="prometheus-node-exporter.service"

if ! command -v systemctl >/dev/null 2>&1; then
  echo "Systemctl is not available; cannot check $SERVICE_NAME."
  exit 1
fi

LOAD_STATE=$(systemctl show "$SERVICE_NAME" --property=LoadState --value 2>/dev/null)
if [ "$LOAD_STATE" != "loaded" ]; then
  echo "$SERVICE_NAME is not available."
  exit 1
fi

mkdir -p /etc/systemd/system/prometheus-node-exporter.service.d

tee /etc/systemd/system/prometheus-node-exporter.service.d/override.conf << 'EOF'
[Unit]
After=network-online.target tailscaled.service
Wants=network-online.target tailscaled.service
StartLimitIntervalSec=0

[Service]
Restart=always
RestartSec=5
EOF

echo "Reloading systemd daemon..."
systemctl daemon-reload

echo "Restarting $SERVICE_NAME..."
systemctl restart "$SERVICE_NAME"

echo "$SERVICE_NAME has been fixed and restarted successfully."
