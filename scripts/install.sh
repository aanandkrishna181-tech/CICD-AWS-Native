#!/bin/bash
set -e

APP_DIR="/var/www/cicd-aws-native"

echo "Installing application dependencies..."

apt-get update -y
apt-get install -y python3 python3-venv python3-pip nginx

mkdir -p "$APP_DIR"

if ! id cicdapp >/dev/null 2>&1; then
    useradd --system --home "$APP_DIR" --shell /usr/sbin/nologin cicdapp
fi

cat > /etc/nginx/sites-available/cicd-aws-native <<'EOF'
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
EOF

ln -sf /etc/nginx/sites-available/cicd-aws-native /etc/nginx/sites-enabled/cicd-aws-native
rm -f /etc/nginx/sites-enabled/default

nginx -t
systemctl enable nginx
systemctl restart nginx

echo "Installation completed successfully."