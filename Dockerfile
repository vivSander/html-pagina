# Lichte basisimage
FROM alpine:latest

# bash voor het script, busybox-extras voor de kleine webserver httpd
RUN apk add --no-cache bash busybox-extras

WORKDIR /app

COPY script.sh .
COPY index.html www/

RUN chmod +x script.sh

ENTRYPOINT ["./script.sh"]
