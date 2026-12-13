# MiniGram на Render (бесплатно)

1. Залейте папку проекта в репозиторий GitHub (корень репозитория = папка с server.js).
2. render.com → New → Blueprint → выберите репозиторий → Apply.
   (Либо New → Web Service: Build `npm install --omit=dev`, Start `node server.js`, Plan Free.)
3. Когда деплой закончится, адрес вида https://minigram-xxxx.onrender.com:
   - сайт:       https://…onrender.com/
   - Telegram-стиль: https://…onrender.com/tg
   - админка:    https://…onrender.com/admin
4. Пароль админки: Dashboard → ваш сервис → Environment → ADMIN_PASSWORD (Reveal). Логин «owner».
5. APK: GitHub → Actions → Build APK → Run workflow → вставьте адрес из шага 3.

Внимание: на бесплатном тарифе диск временный (data.json стирается при перезапуске/обновлении)
и сервис засыпает после 15 минут без запросов.
