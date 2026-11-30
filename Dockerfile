# Lichte basisimage
FROM alpine:latest

# bash voor het script, busybox-extras voor de kleine webserver httpd
RUN apk add --no-cache bash busybox-extras

WORKDIR /app

COPY script.sh .
COPY index.html www/

# Verwijder Windows-regeleinden (CRLF) en maak het script uitvoerbaar
RUN sed -i 's/\r$//' script.sh && chmod +x script.sh

ENTRYPOINT ["./script.sh"]
