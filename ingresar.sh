#!/bin/bash

set -e

cd "$(dirname "$0")"

echo "Iniciando entorno de Ansible..."
docker compose up -d

echo "Ingresando al contenedor..."
docker compose exec ansible bash