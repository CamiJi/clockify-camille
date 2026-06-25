FROM php:8.3-fpm-alpine

RUN apk add --no-cache \
    bash git curl libpq-dev oniguruma-dev icu-dev zip unzip

RUN docker-php-ext-install pdo pdo_pgsql intl mbstring

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
