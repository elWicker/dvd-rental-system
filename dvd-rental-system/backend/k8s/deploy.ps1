# Script PowerShell para desplegar la aplicación en Kubernetes (Windows)
# Asegúrate de tener kubectl y Minikube configurados

Write-Host "🚀 Iniciando despliegue en Kubernetes..." -ForegroundColor Green

# Verificar que Minikube está corriendo
$minikubeStatus = minikube status 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Minikube no está corriendo. Iniciando Minikube..." -ForegroundColor Yellow
    minikube start
}

# Habilitar el addon de ingress
Write-Host "📦 Habilitando Ingress en Minikube..." -ForegroundColor Cyan
minikube addons enable ingress

# Configurar Docker para usar el entorno de Minikube
Write-Host "🔧 Configurando Docker para Minikube..." -ForegroundColor Cyan
& minikube docker-env | Invoke-Expression

# Construir la imagen Docker del backend
Write-Host "🔨 Construyendo imagen Docker del backend..." -ForegroundColor Cyan
Set-Location ..
docker build -t dvd-api:latest -f Dockerfile .
Set-Location k8s

# Aplicar los manifiestos de Kubernetes
Write-Host "📝 Aplicando manifiestos de Kubernetes..." -ForegroundColor Cyan
kubectl apply -f .

# Esperar a que los pods estén listos
Write-Host "⏳ Esperando a que los pods estén listos..." -ForegroundColor Yellow
kubectl wait --for=condition=ready pod -l app=postgres --timeout=120s
kubectl wait --for=condition=ready pod -l app=api --timeout=120s

# Obtener la IP de Minikube
$minikubeIP = minikube ip
Write-Host ""
Write-Host "✅ Despliegue completado!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Próximos pasos:" -ForegroundColor Cyan
Write-Host "1. Agrega esta línea a tu archivo hosts (C:\Windows\System32\drivers\etc\hosts):" -ForegroundColor White
Write-Host "   $minikubeIP  dvd-api.local" -ForegroundColor Yellow
Write-Host ""
Write-Host "2. Verifica que el Ingress está funcionando:" -ForegroundColor White
Write-Host "   kubectl get ingress" -ForegroundColor Yellow
Write-Host ""
Write-Host "3. Espera unos segundos y prueba la API:" -ForegroundColor White
Write-Host "   curl http://dvd-api.local/" -ForegroundColor Yellow
Write-Host ""
Write-Host "4. Si necesitas importar la base de datos, copia restore.sql al pod de postgres y ejecútalo:" -ForegroundColor White
Write-Host "   kubectl cp ..\restore.sql postgres-<pod-id>:/tmp/restore.sql" -ForegroundColor Yellow
Write-Host "   kubectl exec -it postgres-<pod-id> -- psql -U postgres -d dvdrental -f /tmp/restore.sql" -ForegroundColor Yellow
Write-Host ""
