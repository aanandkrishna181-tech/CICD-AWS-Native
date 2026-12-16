
#!/bin/bash
set -e

APP_DIR="/var/www/cicd-aws-native"

cd "$APP_DIR"

python3 -m venv venv
venv/bin/pip install -r app/requirements.txt

systemctl stop cicd-aws-native || true

cat > /etc/systemd/system/cicd-aws-native.service <<'EOF'
[Unit]
Description=AWS Native CI/CD Flask Application
After=network.target

[Service]
User=root
WorkingDirectory=/var/www/cicd-aws-native
ExecStart=/var/www/cicd-aws-native/venv/bin/gunicorn --workers 2 --bind 0.0.0.0:5000 app.app:app
Restart=always

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable cicd-aws-native
systemctl restart cicd-aws-native

echo "Application started successfully."
