#!/bin/bash

set -e

echo "[apache2] Starting up"

case "${FIX_WWW_DATA}" in
  "")
    echo "[apache2] env FIX_WWW_DATA is not set. Skipping..."
    ;;
  "false")
    echo "[apache2] env FIX_WWW_DATA is set to false. Skipping..."
    ;;
  "true")
    echo "[apache2] Changing permissions for /var/www path. Please wait."
    if [ -d "/var/www" ]; then
      chown www-data:www-data /var/www -R
      if [ $? -eq 0 ]; then
        echo "[apache2] Permissions changed successfully."
      else
        echo "[apache2] Error changing permissions for /var/www."
        exit 1
      fi
    else
      echo "[apache2] /var/www directory not found. Skipping permission change."
    fi
    ;;
  *)
    echo "[apache2] env FIX_WWW_DATA is set to an invalid value. Skipping..."
    ;;
esac

# mod_removeip is off in the image (it rewrites every client address to 127.0.0.1)
case "${APACHE_REMOVEIP}" in
  "true")
    echo "[apache2] env APACHE_REMOVEIP=true: enabling mod_removeip (client IPs become 127.0.0.1)"
    a2enmod -q removeip
    ;;
  ""|"false")
    a2dismod -q -f removeip > /dev/null 2>&1 || true
    ;;
  *)
    echo "[apache2] env APACHE_REMOVEIP is set to an invalid value (true|false). Leaving mod_removeip off."
    a2dismod -q -f removeip > /dev/null 2>&1 || true
    ;;
esac

if [ -f /etc/apache2/envvars ]; then
  source /etc/apache2/envvars
else
  echo "[apache2] Warning: /etc/apache2/envvars not found."
fi

echo "[apache2] Waiting for php-fpm socket"
for i in $(seq 50); do
  [ -S /run/php/php-fpm.sock ] && break
  sleep 0.1
done
[ -S /run/php/php-fpm.sock ] || echo "[apache2] Warning: fpm socket not ready, starting anyway"

echo "[apache2] Starting Apache in the foreground."
exec /usr/sbin/apache2 -D FOREGROUND
