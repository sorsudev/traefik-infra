#!/usr/bin/env bash

ENV_FILE=".env"

echo "🔧 Generando archivo .env para Docker Compose"
echo

# Si ya existe el archivo .env, pedir confirmación
if [ -f "$ENV_FILE" ]; then
    read -p "⚠️ El archivo .env ya existe. ¿Deseas reemplazarlo? (y/n): " overwrite
    if [ "$overwrite" != "y" ]; then
        echo "❌ Cancelado. No se generó un nuevo archivo."
        exit 0
    fi
fi

# Crear archivo .env
cat <<EOF > $ENV_FILE
MYSQL_DATABASE=$(pwgen -A -s  30)
MYSQL_USER=$(pwgen -A -s  30)
MYSQL_PASSWORD=$(pwgen -A -s  30)

KEY=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 164 ; echo '')
SECURE_KEY=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 164 ; echo '')
LOGGED_KEY=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 164 ; echo '')
NONCE_KEY=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 164 ; echo '')
SALT=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 164 ; echo '')
SECURE_SALT=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 164 ; echo '')
LOGGED_SALT=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 164 ; echo '')
NONCE_SALT=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 164 ; echo '')

DOMAIN=
DB_HOST=mariadb_server
REDIS_PASSWORD=
REDIS_HOST=redis_server
EOF

echo "✅ Archivo .env generado correctamente."
echo "Puedes ejecutarlo con:  docker compose --env-file .env up --build"
