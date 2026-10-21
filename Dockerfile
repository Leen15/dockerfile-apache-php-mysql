FROM leen15/apache-php:php74

# Labels
LABEL maintainer "luca@smartdomotik.com"

# Mysql packages
RUN apt-get update -q && apt-get install -yqq \
    php7.4-mysql

# Start apache
CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]
