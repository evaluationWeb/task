FROM php:8.5-apache

# Apache: mod_rewrite
RUN a2enmod rewrite

# Dépendances pour extensions + Composer
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        g++ \
        libicu-dev \
        libzip-dev \
        zlib1g-dev \
        libsodium-dev \
        libonig-dev \
        unzip \
        git \
        curl \
        pkg-config; \
    docker-php-ext-install -j"$(nproc)" intl mbstring pdo_mysql zip sodium; \
    rm -rf /var/lib/apt/lists/*

# Installer Composer globalement
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# (Optionnel) changer le DocumentRoot via ARG/ENV
ARG APACHE_DOCUMENT_ROOT=/var/www/html
ENV APACHE_DOCUMENT_ROOT=${APACHE_DOCUMENT_ROOT}
RUN sed -ri -e "s!/var/www/html!${APACHE_DOCUMENT_ROOT}!g" \
      /etc/apache2/sites-available/*.conf /etc/apache2/apache2.conf

WORKDIR /var/www/html
