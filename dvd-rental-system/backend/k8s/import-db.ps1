# Script PowerShell para importar la base de datos restore.sql en PostgreSQL en Kubernetes

Write-Host "📦 Importando base de datos..." -ForegroundColor Cyan

# Obtener el nombre del pod de PostgreSQL
$postgresPod = kubectl get pods -l app=postgres -o jsonpath='{.items[0].metadata.name}'

if (-not $postgresPod) {
    Write-Host "❌ No se encontró el pod de PostgreSQL. Asegúrate de que está corriendo." -ForegroundColor Red
    exit 1
}

Write-Host "📋 Pod de PostgreSQL encontrado: $postgresPod" -ForegroundColor Green

# Verificar que el pod está listo
Write-Host "⏳ Esperando a que el pod esté listo..." -ForegroundColor Yellow
kubectl wait --for=condition=ready pod/$postgresPod --timeout=60s

# Copiar el archivo restore.sql al pod
Write-Host "📤 Copiando restore.sql al pod..." -ForegroundColor Cyan
kubectl cp ..\restore.sql ${postgresPod}:/tmp/restore.sql

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error al copiar el archivo. Verifica que el archivo existe en ..\restore.sql" -ForegroundColor Red
    exit 1
}

# Esperar un poco para que PostgreSQL esté completamente listo
Write-Host "⏳ Esperando a que PostgreSQL esté listo..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Ejecutar el script SQL
Write-Host "🗄️  Importando datos en la base de datos..." -ForegroundColor Cyan
kubectl exec -it $postgresPod -- psql -U postgres -d dvdrental -f /tmp/restore.sql

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Base de datos importada exitosamente!" -ForegroundColor Green
} else {
    Write-Host "❌ Error al importar la base de datos. Verifica los logs del pod." -ForegroundColor Red
    exit 1
}

# Limpiar el archivo temporal
Write-Host "🧹 Limpiando archivo temporal..." -ForegroundColor Cyan
kubectl exec $postgresPod -- rm /tmp/restore.sql

Write-Host "✅ Proceso completado!" -ForegroundColor Green
