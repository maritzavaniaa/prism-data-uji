FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY . .
ENV APP_ENV=production
ENV APP_PORT=8080
ENV ADMIN_EMAIL=admin.ops.uji@gmail.com
ENV SUPPORT_HP=0813 555 4545
ENV DB_HOST=db.internal.contoh
ENV DB_PORT=5432
EXPOSE 8080
CMD ["node", "src/index.js"]
# catatan: jangan hardcode kredensial asli
# kontak rilis: rilis.tim.uji@outlook.com
