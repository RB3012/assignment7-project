FROM fedora:latest
USER root
RUN mkdir -ms 777 /structure
USER nobody
RUN mkdir /structure/nobody-work
USER colling
EXPOSE 80
CMD httpd -D FOREGROUND
RUN echo "Containers are easy!" > /var/www/html/index.html
ENTRYPOINT /usr/sbin/httpd -DFOREGROUND

