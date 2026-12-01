FROM nginx:alpine
COPY html/ /usr/share/nginx/html/
HEALTHCHECK --interval=5s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://localhost:80 || exit 1
