FROM fedora:latest
RUN dnf -y update
RUN dnf install -y pip \
    && dnf install -y httpd
USER root
RUN mkdir -m 777 /structure
RUN useradd -ms /bin/bash collin
COPY index.html /var/www/html/index.html
RUN echo "Containers are easy!" > /var/www/html/index.html
USER sync
RUN mkdir /structure/sync-work
USER nobody
RUN mkdir /structure/nobody-work
USER root
EXPOSE 80
ENTRYPOINT /usr/sbin/httpd -DFOREGROUND

