# Script para iniciar PostgreSQL con Docker en Windows (PowerShell)

Write-Host "🐘 Iniciando PostgreSQL con Docker..." -ForegroundColor Cyan

docker run --name dvdrental-test `
  -e POSTGRES_USER=postgres `
  -e POSTGRES_PASSWORD=postgres `
  -e POSTGRES_DB=dvdrental `
  -p 5432:5432 `
  -d postgres:15

Write-Host "✅ PostgreSQL iniciado en puerto 5432" -ForegroundColor Green

Write-Host "`n⏳ Esperando a que PostgreSQL esté listo..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

Write-Host "`n📥 Importando datos de dvdrental..." -ForegroundColor Cyan
docker exec -i dvdrental-test psql -U postgres -d dvdrental < restore.sql

Write-Host "`n✅ Base de datos lista!" -ForegroundColor Green
Write-Host "`nAhora puedes ejecutar:" -ForegroundColor Cyan
Write-Host "  npm test"
