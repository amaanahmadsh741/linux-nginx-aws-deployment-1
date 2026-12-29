#!/usr/bin/env bash
# Run on the Ubuntu EC2 server: bash scripts/install-nginx.sh
set -euo pipefail

# Move to the project root, wherever the script is run from
cd "$(dirname "$0")/.."

sudo apt update
sudo apt install -y nginx
sudo systemctl enable --now nginx
sudo cp website/index.html website/style.css /var/www/html/

# Confirm Nginx is responding
curl -fI http://localhost
echo "Deployment complete."
