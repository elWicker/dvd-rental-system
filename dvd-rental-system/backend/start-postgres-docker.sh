#!/bin/bash

# Script para iniciar PostgreSQL con Docker para testing

echo "🐘 Iniciando PostgreSQL con Docker..."

docker run --name dvdrental-test \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=dvdrental \
  -p 5432:5432 \
  -d postgres:15

echo "✅ PostgreSQL iniciado en puerto 5432"
echo ""
echo "⏳ Esperando a que PostgreSQL esté listo..."
sleep 5

echo "📥 Importando datos de dvdrental..."
docker exec -i dvdrental-test psql -U postgres -d dvdrental < restore.sql

echo "✅ Base de datos lista!"
echo ""
echo "Ahora puedes ejecutar:"
echo "  npm test"
