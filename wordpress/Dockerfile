
FROM wordpress:php8.3-apache

COPY php-custom.ini /usr/local/etc/php/conf.d/zz-custom.ini

RUN set -eux; \
    for f in /etc/apache2/mods-enabled/mpm_*.load /etc/apache2/mods-enabled/mpm_*.conf; do \
        if [ -e "$f" ]; then \
            a2dismod "$(basename "$f" .load)" || true; \
            rm -f "$f"; \
        fi; \
    done; \
    a2enmod mpm_prefork; \
    echo "ServerName localhost" > /etc/apache2/conf-available/servername.conf; \
    a2enconf servername; \
    apache2ctl -M; \
    apache2ctl configtest

COPY --chmod=755 railway-entrypoint.sh /usr/local/bin/
ENTRYPOINT ["railway-entrypoint.sh"]
CMD ["apache2-foreground"]
