# ⚡ QUICKSTART - Comienza en 3 minutos

## 1️⃣ Instala dependencias (30 segundos)
```bash
cd backend
npm install
```
✅ **COMPLETADO** (ya instalé)

---

## 2️⃣ Inicia PostgreSQL (1 minuto)

### Windows (Recomendado - Docker)
```powershell
cd backend
.\start-postgres-docker.ps1
```

### Linux/Mac
```bash
cd backend
bash ./start-postgres-docker.sh
```

### Alternativa: Con Docker Compose
```bash
docker-compose up -d
```

✅ **Espera a que muestre "Base de datos lista"**

---

## 3️⃣ Ejecuta los tests (1 minuto)
```bash
cd backend
npm test
```

### Resultado esperado:
```
🎬 SUITE DE TESTS: DVD RENTAL SYSTEM

✅ Prueba de Conexión Básica
  √ GET / debería retornar mensaje de bienvenida

✅ Operaciones de Rentas
  √ POST /rentas debería crear una renta
  √ GET /rentas/no-devueltos
  √ GET /clientes/1/rentas

✅ Devoluciones
  √ PATCH /rentas/:id/devolucion

✅ Cancelaciones
  √ PATCH /rentas/:id/cancelar

✅ Reportes
  √ GET /reportes/dvds-mas-rentados
  √ GET /reportes/ganancia-staff

✅ Manejo de Errores
  √ POST /rentas sin datos
  √ GET /clientes/abc/rentas

════════════════════════════════════════════════════════════
TESTS:       10 passed
SUITES:      1 passed
TIEMPO:      ~2 segundos
════════════════════════════════════════════════════════════
```

---

## 🎉 ¡LISTO!

Ahora tienes:
- ✅ Tests que prueban REALMENTE el funcionamiento
- ✅ Ejecución automática en cada commit
- ✅ CI/CD automático en GitHub
- ✅ Prevención de errores antes de desplegar

---

## 📝 Comandos útiles

```bash
# Ejecutar tests
npm test

# Tests en modo "observación" (se re-ejecutan al cambiar código)
npm run test:watch

# Ver cobertura de tests
npm run test:coverage

# Ejecutar servidor localmente
npm start

# Tests con formato CI/CD (para GitHub)
npm run test:ci
```

---

## ❓ ¿Qué pasa ahora?

### Cada vez que hagas commit:
1. Git ejecuta automáticamente los tests
2. Si pasan ✅ → Se permite el commit
3. Si fallan ❌ → Se cancela el commit

### Cada vez que hagas push a GitHub:
1. GitHub Actions ejecuta los tests automáticamente
2. Si pasan ✅ → Se permite mergear a main
3. Si fallan ❌ → Se bloquea el merge

---

## 🆘 Si hay problemas

### "La autentificación password falló"
```
Solución: PostgreSQL no está corriendo
→ Ejecuta: .\start-postgres-docker.ps1 (Windows)
→ O:       bash ./start-postgres-docker.sh (Linux/Mac)
```

### "Puerto 5432 ya está en uso"
```
Solución: Detén el contenedor anterior
→ docker stop dvdrental-test
→ docker rm dvdrental-test
→ Luego ejecuta start-postgres-docker
```

### "Los tests fallan con timeout"
```
Solución: PostgreSQL tarda en responder
→ Espera 10 segundos más
→ O aumenta testTimeout en jest.config.js
```

---

## 📚 Documentación completa

- `TESTING.md` - Guía detallada de testing
- `README-TESTS.md` - Visión general del sistema
- `IMPLEMENTACION.md` - Qué cambió
- `ARQUITECTURA-TESTING.txt` - Diagramas visuales

---

**¡Ahora tus tests corren automáticamente!** 🚀
