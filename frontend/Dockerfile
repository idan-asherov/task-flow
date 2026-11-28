# Frontend image: nginx serves the static page and proxies /api to the backend
# container in the same Pod (127.0.0.1:3000). Build context = frontend/
FROM nginxinc/nginx-unprivileged:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
COPY css /usr/share/nginx/html/css
COPY js /usr/share/nginx/html/js
EXPOSE 8080
