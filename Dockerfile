FROM nginx:alpine

COPY files/index.html /usr/share/nginx/html/index.html

EXPOSE 80
