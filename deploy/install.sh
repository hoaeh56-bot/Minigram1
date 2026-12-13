#!/usr/bin/env bash
# Установка MiniGram на Ubuntu/Debian VDS. Запуск от root:  bash deploy/install.sh
# Пароль админки: ADMIN_PASSWORD=... bash deploy/install.sh   (иначе сгенерируется и будет показан)
set -e
APP=/opt/minigram
apt-get update -y && apt-get install -y curl ufw rsync
command -v node >/dev/null || { curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && apt-get install -y nodejs; }
mkdir -p $APP
rsync -a --exclude node_modules --exclude data.json --exclude uploads --exclude .git ./ $APP/
cd $APP && npm install --omit=dev
[ -n "$ADMIN_PASSWORD" ] || ADMIN_PASSWORD=$(head -c 12 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 14)
cat > /etc/systemd/system/minigram.service <<EOF
[Unit]
Description=MiniGram
After=network.target
[Service]
WorkingDirectory=$APP
Environment=PORT=80
Environment=ADMIN_PORT=8080
Environment=ADMIN_PASSWORD=$ADMIN_PASSWORD
ExecStart=$(command -v node) server.js
AmbientCapabilities=CAP_NET_BIND_SERVICE
Restart=always
[Install]
WantedBy=multi-user.target
EOF
chmod 600 /etc/systemd/system/minigram.service
systemctl daemon-reload && systemctl enable --now minigram
ufw allow 22/tcp; ufw allow 80/tcp; ufw allow 8080/tcp; ufw --force enable
IP=$(curl -s ifconfig.me || echo IP)
echo; echo "Сайт:    http://$IP/"; echo "Админка: http://$IP:8080/   пароль: $ADMIN_PASSWORD"
