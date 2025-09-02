#!/usr/bin/env bash
set -eux
PHP_VER=7.3.31
cd /usr/local/src
wget https://www.php.net/distributions/php-${PHP_VER}.tar.gz
tar -xzf php-${PHP_VER}.tar.gz
cd php-${PHP_VER}
APXS=/usr/local/apache2/bin/apxs
./configure \
  --with-apxs2=${APXS} \
  --with-zlib --with-openssl --with-curl --with-zip \
  --with-pdo-mysql --with-mysqli \
  --enable-mbstring --with-jpeg --with-png \
  --without-pear
make -j"$(nproc)"
make install
mkdir -p /usr/local/lib
cp php.ini-production /usr/local/lib/php.ini || true
test -f /usr/local/apache2/modules/libphp7.so
