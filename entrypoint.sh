#!/usr/bin/env bash
set -euo pipefail
echo "Verificando configuração do Apache..."
/usr/local/apache2/bin/apachectl -t
echo "Apache:"
/usr/local/apache2/bin/httpd -V | egrep 'Server version|Server MPM|HTTPD_ROOT|SERVER_CONFIG_FILE' || true
echo "Módulos (dinâmicos):"
/usr/local/apache2/bin/apachectl -M | sort || true
echo "Iniciando Apache 2.4.49 (vulnerável) em foreground..."
exec /usr/local/apache2/bin/httpd -D FOREGROUND
