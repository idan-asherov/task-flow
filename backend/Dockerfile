# Backend image: Express API only (port 3000). Build context = backend/
FROM node:22-alpine
ENV NODE_ENV=production PORT=3000 DATA_FILE=/data/tasks.json
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY src ./src
RUN mkdir -p /data && chown -R node:node /data /app
USER node
EXPOSE 3000
CMD ["node", "src/server.js"]
