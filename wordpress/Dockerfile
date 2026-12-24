FROM wordpress:php8.3-apache

# Konfigurasi PHP
COPY php-custom.ini /usr/local/etc/php/conf.d/zz-custom.ini

# Hilangkan warning ServerName Apache
RUN echo "ServerName localhost" > /etc/apache2/conf-available/servername.conf \
 && a2enconf servername

# Fix Apache MPM conflict
RUN a2dismod mpm_event || true
RUN a2dismod mpm_worker || true
RUN a2enmod mpm_prefork

# Validate Apache configuration
RUN apache2ctl configtest
