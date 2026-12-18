FROM nginx:latest

RUN apt-get update

COPY index.html /usr/share/nginx/html/

ADD https://devopsinsiders.com/assets/logo-dark.png /usr/src/things/

ADD logo-dark.png /usr/src/things/