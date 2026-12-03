FROM nginx:alpine

COPY files/index.html /usr/share/nginx/html/index.html
COPY files/nginx-status.conf /etc/nginx/conf.d/status.conf

EXPOSE 80
