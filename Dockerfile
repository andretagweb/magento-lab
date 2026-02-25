FROM php:8.2-fpm

# ====== ARGUMENTOS PARA ALINHAR UID/GID ======
ARG UID=1000
ARG GID=1000

# ====== INSTALA DEPENDÊNCIAS ======
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libzip-dev \
    libicu-dev \
    libxml2-dev \
    libxslt1-dev \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libonig-dev \
    libcurl4-openssl-dev \
    libssl-dev \
    libgmp-dev \
    libmagickwand-dev \
    libwebp-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp \
    && docker-php-ext-install \
        bcmath \
        ctype \
        curl \
        dom \
        fileinfo \
        gd \
        intl \
        mbstring \
        mysqli \
        pdo_mysql \
        soap \
        sockets \
        xsl \
        zip

# ====== INSTALL COMPOSER ======
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# ====== AJUSTA PHP-FPM ======
RUN sed -i 's|listen = 127.0.0.1:9000|listen = 9000|' /usr/local/etc/php-fpm.d/www.conf

# ====== MEMORY DECENTE ======
RUN echo "memory_limit=2048M" > /usr/local/etc/php/conf.d/99-memory-limit.ini

# ====== ALINHA UID/GID DO WWW-DATA COM WSL ======
RUN groupmod -g ${GID} www-data \
    && usermod -u ${UID} -g ${GID} www-data

WORKDIR /var/www/html

# ====== RODA COMO WWW-DATA (NÃO ROOT) ======
USER www-data