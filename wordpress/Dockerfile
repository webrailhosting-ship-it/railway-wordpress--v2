FROM wordpress:php8.3-apache

COPY php-custom.ini /usr/local/etc/php/conf.d/zz-custom.ini

RUN echo "ServerName localhost" > /etc/apache2/conf-available/servername.conf \
 && a2enconf servername

# Remove all enabled MPM modules
RUN rm -f /etc/apache2/mods-enabled/mpm_*.load \
          /etc/apache2/mods-enabled/mpm_*.conf \
 && a2enmod mpm_prefork \
 && apache2ctl -M \
 && apache2ctl configtest
