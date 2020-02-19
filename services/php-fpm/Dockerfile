FROM phpdockerio/php73-fpm:latest

WORKDIR /home/app

# Install selected extensions and other stuff
RUN apt-get update \
    && apt-get -y --no-install-recommends install php7.3-mysql php7.3-gd php-yaml \
    && apt-get clean; rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /usr/share/doc/* \
    && usermod -u 1000 www-data

EXPOSE 9000
