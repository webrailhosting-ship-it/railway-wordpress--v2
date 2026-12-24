#!/bin/sh
# Railway starts this image with a second Apache MPM enabled even though the
# build removes it, so Apache exits with AH00534. Enforce prefork at startup.
set -e
rm -f /etc/apache2/mods-enabled/mpm_event.* /etc/apache2/mods-enabled/mpm_worker.*
a2enmod -q mpm_prefork
exec docker-entrypoint.sh "$@"
