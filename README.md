# MiniGram

Мессенджер на Node.js (`server.js`, `ws`) + одностраничный клиент (`index.html`) + отдельная админка (`admin.html`).

## Запуск локально
```
npm install
ADMIN_PASSWORD=свой_пароль PORT=3000 ADMIN_PORT=3001 npm start
```
Сайт: http://localhost:3000 — админка (отдельный сайт): http://localhost:3001
Если `ADMIN_PASSWORD` не задан, пароль генерируется при первом старте и печатается в консоль.
SMS-провайдера нет: код входа показывается прямо в приложении.

## Деплой на VDS (Ubuntu/Debian)
```
scp -r . root@IP:/root/minigram && ssh root@IP
cd /root/minigram && ADMIN_PASSWORD=свой_пароль bash deploy/install.sh
```
Сайт на порту 80, админка на 8080. Рекомендуется: сменить пароль root, войти по SSH-ключу, поставить домен + HTTPS (nginx/certbot).

## Обновление уже работающего сервера (данные сохраняются)
С компьютера (из папки, куда распакован архив):
```
scp MiniGram_vNN.zip root@217.60.17.65:/root/
ssh root@217.60.17.65 "cd /root && rm -rf mg_new && mkdir mg_new && unzip -q MiniGram_vNN.zip -d mg_new && cd mg_new/MiniGram && bash deploy/update.sh"
```
Скрипт делает бэкап data.json (хранит 5 последних), копирует файлы, не трогая `data.json`/`uploads`, и перезапускает сервис. После обновления нажми в браузере Ctrl+F5 (на телефоне — обнови страницу).

## Docker
`cp .env.example .env`, поправить пароль, `touch data.json && mkdir uploads && docker compose up -d --build`

## APK
Залей репозиторий на GitHub → Actions → **Build APK** → Run workflow. Адрес сервера берётся из переменной репозитория `SERVER_URL` (по умолчанию http://217.60.17.65). APK из артефакта `MiniGram-apk` — это оболочка, открывающая твой сервер. (Для HTTPS-домена укажи https:// в `SERVER_URL`.)

Пароли и ключи в репозиторий не кладём.
