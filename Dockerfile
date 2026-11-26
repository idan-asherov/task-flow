# TaskFlow - build context is the repo root (the app serves ../../frontend).
FROM node:22-alpine

ENV NODE_ENV=production \
    PORT=3000 \
    DATA_FILE=/data/tasks.json

# Layout must stay /app/backend + /app/frontend (app.js resolves ../../frontend).
WORKDIR /app/backend
COPY backend/package.json backend/package-lock.json ./
RUN npm ci --omit=dev

COPY backend/src ./src
COPY frontend /app/frontend

# /data holds the JSON file; owned by the unprivileged "node" user.
RUN mkdir -p /data && chown -R node:node /data /app
USER node

EXPOSE 3000
CMD ["node", "src/server.js"]
