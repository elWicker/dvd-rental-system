#!/bin/bash

# Script para desplegar la aplicación en Kubernetes
# Asegúrate de tener kubectl y Minikube configurados

echo "🚀 Iniciando despliegue en Kubernetes..."

# Verificar que Minikube está corriendo
if ! minikube status > /dev/null 2>&1; then
    echo "❌ Minikube no está corriendo. Iniciando Minikube..."
    minikube start
fi

# Habilitar el addon de ingress
echo "📦 Habilitando Ingress en Minikube..."
minikube addons enable ingress

# Construir la imagen Docker del backend
echo "🔨 Construyendo imagen Docker del backend..."
eval $(minikube docker-env)
cd ..
docker build -t dvd-api:latest -f Dockerfile .

# Aplicar los manifiestos de Kubernetes
echo "📝 Aplicando manifiestos de Kubernetes..."
kubectl apply -f k8s/

# Esperar a que los pods estén listos
echo "⏳ Esperando a que los pods estén listos..."
kubectl wait --for=condition=ready pod -l app=postgres --timeout=120s
kubectl wait --for=condition=ready pod -l app=api --timeout=120s

# Obtener la IP de Minikube
MINIKUBE_IP=$(minikube ip)
echo ""
echo "✅ Despliegue completado!"
echo ""
echo "📋 Próximos pasos:"
echo "1. Agrega esta línea a tu archivo /etc/hosts (Linux/Mac) o C:\\Windows\\System32\\drivers\\etc\\hosts (Windows):"
echo "   $MINIKUBE_IP  dvd-api.local"
echo ""
echo "2. Verifica que el Ingress está funcionando:"
echo "   kubectl get ingress"
echo ""
echo "3. Espera unos segundos y prueba la API:"
echo "   curl http://dvd-api.local/"
echo ""
echo "4. Si necesitas importar la base de datos, copia restore.sql al pod de postgres y ejecútalo:"
echo "   kubectl cp restore.sql postgres-<pod-id>:/tmp/restore.sql"
echo "   kubectl exec -it postgres-<pod-id> -- psql -U postgres -d dvdrental -f /tmp/restore.sql"
echo ""
