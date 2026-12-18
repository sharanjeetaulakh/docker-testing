FROM nginx:latest
RUN pwd
RUN apt update
RUN apt install -y 
ADD index.html /usr/share/nginx/html/
ADD https://devopsinsiders.com/assets/logo-dark.png /usr/src/things/

