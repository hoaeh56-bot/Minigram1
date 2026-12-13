#!/usr/bin/env bash
# Обновление MiniGram на VDS БЕЗ потери данных (data.json и uploads не трогаются, пароль админки и сервис остаются).
# Запуск на сервере из папки с новой версией:  bash deploy/update.sh
set -e
APP=/opt/minigram
[ -d "$APP" ] || { echo "Нет $APP — сначала bash deploy/install.sh"; exit 1; }
cp -a $APP/data.json $APP/data.backup.$(date +%Y%m%d-%H%M%S).json 2>/dev/null || true
ls -t $APP/data.backup.*.json 2>/dev/null | tail -n +6 | xargs -r rm -f
rsync -a --exclude node_modules --exclude data.json --exclude 'data.backup.*' --exclude uploads --exclude .git ./ $APP/
cd $APP && npm install --omit=dev --silent
systemctl restart minigram && sleep 1 && systemctl is-active minigram && echo "Готово: сайт обновлён"
