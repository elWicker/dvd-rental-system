# 🧪 Sistema de Testing - DVD Rental System

## ✅ ¿Qué cambió?

### Backend - Tests Reales con Jest

Ahora los tests **prueban realmente el funcionamiento** de la API:

```bash
# Ejecutar tests una sola vez
npm test

# Ver tests en tiempo real (watch mode)
npm run test:watch

# Ver cobertura de tests
npm run test:coverage

# Tests para CI/CD (GitHub Actions)
npm run test:ci
```

### Tests que se ejecutan:

1. **✅ Conexión Básica**
   - Verifica que la API responda en GET /

2. **🎬 Operaciones de Rentas**
   - Crear renta: POST /rentas
   - Ver DVDs no devueltos: GET /rentas/no-devueltos
   - Ver rentas por cliente: GET /clientes/:id/rentas

3. **📦 Devoluciones**
   - Marcar DVD como devuelto: PATCH /rentas/:id/devolucion

4. **❌ Cancelaciones**
   - Cancelar renta: PATCH /rentas/:id/cancelar

5. **📊 Reportes**
   - DVDs más rentados: GET /reportes/dvds-mas-rentados
   - Ganancias por staff: GET /reportes/ganancia-staff

6. **⚠️ Manejo de Errores**
   - Validación de datos inválidos

---

## 🤖 Ejecución Automática

### GitHub Actions

Los tests se ejecutan **automáticamente** cuando:
- ✅ Haces push a `main` o `develop`
- ✅ Abres un Pull Request
- ✅ Cambias archivos en `backend/`

**Archivo:** `.github/workflows/backend-tests.yml`

### Pre-commit Hook (Local)

Los tests también se ejecutan **antes de hacer commit**:

```bash
# En Linux/Mac
chmod +x .git/hooks/pre-commit

# En Windows (PowerShell como admin)
# Se ejecuta automáticamente
```

Si algún test falla, **el commit es cancelado** automáticamente.

---

## 📦 Instalación

```bash
cd backend

# Instalar dependencias
npm install

# Correr tests
npm test
```

---

## 📊 Qué se prueba

| Test | Endpoint | Método | ¿Qué verifica? |
|------|----------|--------|---|
| Conexión | GET / | GET | API responde |
| Crear renta | POST /rentas | POST | Renta creada con ID |
| No devueltos | GET /rentas/no-devueltos | GET | Retorna array de rentas |
| Rentas cliente | GET /clientes/:id/rentas | GET | Rentas del cliente específico |
| Devolver DVD | PATCH /rentas/:id/devolucion | PATCH | Actualiza return_date |
| Cancelar | PATCH /rentas/:id/cancelar | PATCH | Elimina renta |
| Top DVDs | GET /reportes/dvds-mas-rentados | GET | Ranking de DVDs |
| Ganancias | GET /reportes/ganancia-staff | GET | Ganancias por staff |

---

## 🔧 Configuración Avanzada

### Cambiar URL de BD en tests

Edita `backend/index.js` para personalizar:

```javascript
const pool = new Pool({
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'postgres',
  password: process.env.DB_PASSWORD || 'postgres',
  database: process.env.DB_NAME || 'dvdrental',
  port: process.env.DB_PORT || 5432,
});
```

### Ver cobertura detallada

```bash
npm run test:coverage
# Abre coverage/lcov-report/index.html en el navegador
```

---

## ❓ Preguntas Frecuentes

**P: ¿Por qué los tests necesitan la BD?**  
R: Para verificar que realmente se puede conectar y hacer operaciones en la BD. Sin BD real, no se prueba nada.

**P: ¿Qué pasa si un test falla?**  
R: El CI/CD lo detecta y previene el merge. En local, previene el commit.

**P: ¿Puedo agregar más tests?**  
R: Sí, edita `backend/index.test.js` y agrega nuevos `test()` blocks.

---

## 📝 Próximos pasos

- [ ] Agregar tests para validaciones de datos
- [ ] Agregar tests de performance
- [ ] Agregar tests de seguridad SQL injection
- [ ] Configurar Slack notifications en CI/CD

---

**Creado:** Enero 2026  
**Versión:** 1.0  
**Estado:** ✅ Activo
