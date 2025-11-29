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
MYSQL_ROOT_PASSWORD=$(pwgen -A -s 30) 
MYSQL_DATABASE=$(pwgen -A -s  30)
MYSQL_USER=$(pwgen -A -s  30)
MYSQL_PASSWORD=$(pwgen -A -s  30)

POSTGRES_USER=$(pwgen -A -s  30)
POSTGRES_PASSWORD=$(pwgen -A -s  30)
POSTGRES_DB=$(pwgen -A -s  30)

REDISPASS=$(pwgen -A -s 64)
EOF

echo "✅ Archivo .env generado correctamente."
echo "Puedes ejecutarlo con:  docker compose --env-file .env up --build"
