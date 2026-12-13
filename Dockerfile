FROM node:20-alpine
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev
COPY . .
ENV PORT=3000 ADMIN_PORT=3001
EXPOSE 3000 3001
VOLUME ["/app/data"]
CMD ["node","server.js"]
