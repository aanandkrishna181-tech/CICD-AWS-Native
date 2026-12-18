#!/bin/bash
set -e

APP_DIR="/var/www/cicd-aws-native"
SERVICE_FILE="/etc/systemd/system/cicd-aws-native.service"

echo "Preparing application..."

chown -R cicdapp:cicdapp "$APP_DIR"

echo "Creating Python virtual environment..."

runuser -u cicdapp -- python3 -m venv "$APP_DIR/venv"

echo "Installing Python dependencies..."

runuser -u cicdapp -- "$APP_DIR/venv/bin/pip" install --upgrade pip
runuser -u cicdapp -- "$APP_DIR/venv/bin/pip" install -r "$APP_DIR/app/requirements.txt"

echo "Configuring systemd service..."

cat > "$SERVICE_FILE" <<'EOF'
[Unit]
Description=AWS Native CI/CD Flask Application
After=network.target

[Service]
User=cicdapp
Group=cicdapp
WorkingDirectory=/var/www/cicd-aws-native
ExecStart=/var/www/cicd-aws-native/venv/bin/gunicorn --workers 2 --bind 127.0.0.1:5000 app.app:app
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable cicd-aws-native
systemctl restart cicd-aws-native

echo "Application started successfully."