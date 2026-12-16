
#!/bin/bash
set -e

APP_DIR="/var/www/cicd-aws-native"

mkdir -p "$APP_DIR"

apt-get update -y
apt-get install -y python3 python3-venv python3-pip

echo "Installation dependencies completed."
