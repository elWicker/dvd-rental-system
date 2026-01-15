#!/bin/bash

# Script para importar la base de datos restore.sql en PostgreSQL en Kubernetes

echo "📦 Importando base de datos..."

# Obtener el nombre del pod de PostgreSQL
POSTGRES_POD=$(kubectl get pods -l app=postgres -o jsonpath='{.items[0].metadata.name}')

if [ -z "$POSTGRES_POD" ]; then
    echo "❌ No se encontró el pod de PostgreSQL. Asegúrate de que está corriendo."
    exit 1
fi

echo "📋 Pod de PostgreSQL encontrado: $POSTGRES_POD"

# Verificar que el pod está listo
echo "⏳ Esperando a que el pod esté listo..."
kubectl wait --for=condition=ready pod/$POSTGRES_POD --timeout=60s

# Copiar el archivo restore.sql al pod
echo "📤 Copiando restore.sql al pod..."
kubectl cp ../restore.sql $POSTGRES_POD:/tmp/restore.sql

if [ $? -ne 0 ]; then
    echo "❌ Error al copiar el archivo. Verifica que el archivo existe en ../restore.sql"
    exit 1
fi

# Esperar un poco para que PostgreSQL esté completamente listo
echo "⏳ Esperando a que PostgreSQL esté listo..."
sleep 5

# Ejecutar el script SQL
echo "🗄️  Importando datos en la base de datos..."
kubectl exec -it $POSTGRES_POD -- psql -U postgres -d dvdrental -f /tmp/restore.sql

if [ $? -eq 0 ]; then
    echo "✅ Base de datos importada exitosamente!"
else
    echo "❌ Error al importar la base de datos. Verifica los logs del pod."
    exit 1
fi

# Limpiar el archivo temporal
echo "🧹 Limpiando archivo temporal..."
kubectl exec $POSTGRES_POD -- rm /tmp/restore.sql

echo "✅ Proceso completado!"
