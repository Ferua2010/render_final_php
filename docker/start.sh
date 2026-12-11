#!/bin/sh
set -e

# Render informa a porta pela variável PORT
PORT="${PORT:-10000}"
sed -ri "s/^Listen .*/Listen ${PORT}/" /etc/apache2/ports.conf
sed -ri "s/<VirtualHost \*:[0-9]+>/<VirtualHost *:${PORT}>/" /etc/apache2/sites-available/000-default.conf

php artisan package:discover --ansi
php artisan config:clear
php artisan migrate --force

# Seed só no primeiro deploy (SEED_ON_BOOT=true); depois mude para false
if [ "$SEED_ON_BOOT" = "true" ]; then
    php artisan db:seed --force || echo "Seed ignorado (dados já existem)."
fi

exec apache2-foreground
