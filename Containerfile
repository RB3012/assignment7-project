FROM fedora:latest
USER root
RUN mkdir -m 777 /structure
RUN useradd colling
COPY index.html /var/www/html/index.html
RUN echo "Containers are easy!" > /var/www/html/index.html
USER nobody
RUN mkdir /structure/nobody-work
EXPOSE 80
CMD httpd -D FOREGROUND
ENTRYPOINT /usr/sbin/httpd -DFOREGROUND

