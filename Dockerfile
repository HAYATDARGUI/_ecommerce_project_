FROM php:8.1-cli

# Install system deps and sqlite
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       libzip-dev zip unzip git curl libsqlite3-dev \
    && docker-php-ext-install pdo pdo_sqlite \
    && rm -rf /var/lib/apt/lists/*

# Install composer (copy from official composer image)
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

# Keep container lightweight: no node here (we can add a node service later if needed)

CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]
