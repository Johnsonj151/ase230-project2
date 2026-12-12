#!/bin/bash
set -e

cd "$(dirname "$0")"

if [ ! -f .env ]; then
    cp env.example .env
fi

mkdir -p laravel

docker compose build

if [ ! -f laravel/artisan ]; then
    docker compose run --rm --no-deps -T \
        -e COMPOSER_ALLOW_SUPERUSER=1 \
        php composer create-project laravel/laravel . "^13.0" --no-interaction
fi

docker compose run --rm --no-deps -T php chown -R "$(id -u):$(id -g)" /var/www/html
cp -R api-src/app/. laravel/app/
cp -R api-src/database/. laravel/database/
cp -R api-src/routes/. laravel/routes/
cp -R api-src/bootstrap/. laravel/bootstrap/
cp -R api-src/public/. laravel/public/
cp api-src/composer.json laravel/
cp api-src/composer.lock laravel/

docker compose run --rm --no-deps -T \
    -e COMPOSER_ALLOW_SUPERUSER=1 \
    php composer install --no-interaction

if [ ! -f laravel/.env ]; then
    cp laravel/.env.example laravel/.env
fi

docker compose run --rm --no-deps -T php sh -c '
sed -i "/^DB_/d; /^# *DB_/d; /^SESSION_DRIVER=/d; /^CACHE_STORE=/d; /^QUEUE_CONNECTION=/d" .env

cat >> .env <<ENV
DB_CONNECTION=mysql
DB_HOST=mysql
DB_PORT=3306
DB_DATABASE=gamedb
DB_USERNAME=gameuser
DB_PASSWORD=gamepass123
SESSION_DRIVER=file
CACHE_STORE=file
QUEUE_CONNECTION=sync
ENV
'

if ! grep -q '^APP_KEY=base64:' laravel/.env; then
    docker compose run --rm --no-deps -T php php artisan key:generate --force
fi

docker compose run --rm --no-deps -T php \
    chown -R www-data:www-data storage bootstrap/cache

docker compose up -d --wait

docker compose exec -T php php artisan config:clear
docker compose exec -T php php artisan migrate --force
docker compose exec -T php php artisan db:seed --class=GameSeeder --force
docker compose exec -T php php artisan db:seed --class=UserSeeder --force

docker compose ps

echo "Setup complete!"
echo "API: http://localhost:8000/api/games"
echo "Browser client: http://localhost:8000/test_client.html"
echo "Run tests: bash test_curl.sh"
