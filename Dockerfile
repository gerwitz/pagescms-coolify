FROM node:22-bookworm-slim
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY pagescms.config.ts ./
RUN npm run build && install -d -o node -g node /var/lib/pagescms /app/node_modules/.vite-temp
ENV NODE_ENV=production \
    DATABASE_URL=file:/var/lib/pagescms/pagescms.db
USER node
EXPOSE 3000
CMD ["sh", "-c", "npm run migrate -- --local && exec npm start -- --host 0.0.0.0 --port 3000"]
