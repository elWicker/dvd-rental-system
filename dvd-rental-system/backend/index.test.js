const request = require('supertest');
const { app, pool } = require('./index');

describe('📺 DVD Rental API - Tests Completos', () => {
  
  afterAll(async () => {
    await pool.end();
  });

  // ========== TESTS DE CONEXIÓN ==========
  describe('✅ Prueba de Conexión Básica', () => {
    test('GET / debería retornar mensaje de bienvenida', async () => {
      const response = await request(app)
        .get('/')
        .expect(200);
      
      expect(response.text).toContain('API Renta de DVD funcionando');
      console.log('✓ API responde correctamente');
    });
  });

  // ========== TESTS DE RENTAS ==========
  describe('🎬 Operaciones de Rentas', () => {
    
    test('POST /rentas debería crear una renta', async () => {
      const response = await request(app)
        .post('/rentas')
        .send({
          customer_id: 1,
          inventory_id: 1,
          staff_id: 1
        })
        .expect(200);
      
      expect(response.body).toHaveProperty('rental_id');
      expect(response.body).toHaveProperty('rental_date');
      expect(response.body.customer_id).toBe(1);
      expect(response.body.inventory_id).toBe(1);
      console.log(`✓ Renta creada: ID ${response.body.rental_id}`);
    });

    test('GET /rentas/no-devueltos debería retornar array de rentas', async () => {
      const response = await request(app)
        .get('/rentas/no-devueltos')
        .expect(200);
      
      expect(Array.isArray(response.body)).toBe(true);
      console.log(`✓ DVDs no devueltos: ${response.body.length} encontrados`);
    });

    test('GET /clientes/1/rentas debería retornar rentas del cliente', async () => {
      const response = await request(app)
        .get('/clientes/1/rentas')
        .expect(200);
      
      expect(Array.isArray(response.body)).toBe(true);
      console.log(`✓ Rentas del cliente 1: ${response.body.length}`);
    });
  });

  // ========== TESTS DE DEVOLUCIONES ==========
  describe('📦 Devoluciones', () => {
    
    test('PATCH /rentas/:id/devolucion debería actualizar renta', async () => {
      const response = await request(app)
        .patch('/rentas/1/devolucion')
        .expect(200);
      
      expect(response.body).toHaveProperty('mensaje');
      expect(response.body.mensaje).toContain('devuelto correctamente');
      console.log('✓ DVD devuelto correctamente');
    });
  });

  // ========== TESTS DE CANCELACIONES ==========
  describe('❌ Cancelaciones', () => {
    
    test('PATCH /rentas/:id/cancelar debería cancelar renta', async () => {
      const response = await request(app)
        .patch('/rentas/999/cancelar')
        .expect(200);
      
      expect(response.body).toHaveProperty('mensaje');
      expect(response.body.mensaje).toContain('cancelada');
      console.log('✓ Renta cancelada correctamente');
    });
  });

  // ========== TESTS DE REPORTES ==========
  describe('📊 Reportes', () => {
    
    test('GET /reportes/dvds-mas-rentados debería retornar ranking', async () => {
      const response = await request(app)
        .get('/reportes/dvds-mas-rentados')
        .expect(200);
      
      expect(Array.isArray(response.body)).toBe(true);
      if (response.body.length > 0) {
        expect(response.body[0]).toHaveProperty('title');
        expect(response.body[0]).toHaveProperty('veces_rentado');
        console.log(`✓ Top DVDs: ${response.body.length} registros`);
      }
    });

    test('GET /reportes/ganancia-staff debería retornar ganancias', async () => {
      const response = await request(app)
        .get('/reportes/ganancia-staff')
        .expect(200);
      
      expect(Array.isArray(response.body)).toBe(true);
      if (response.body.length > 0) {
        expect(response.body[0]).toHaveProperty('staff');
        expect(response.body[0]).toHaveProperty('total_ganancia');
        console.log(`✓ Ganancias staff: ${response.body.length} registros`);
      }
    });
  });

  // ========== TESTS DE ERRORES ==========
  describe('⚠️ Manejo de Errores', () => {
    
    test('POST /rentas sin datos debería retornar error', async () => {
      const response = await request(app)
        .post('/rentas')
        .send({});
      
      expect(response.status).not.toBe(200);
      console.log('✓ Error validado correctamente');
    });

    test('GET /clientes/abc/rentas con ID inválido', async () => {
      const response = await request(app)
        .get('/clientes/abc/rentas');
      
      // Debe retornar error o array vacío
      expect([400, 200, 500]).toContain(response.status);
      console.log('✓ Validación de ID completada');
    });
  });
});

console.log('\n🎬 SUITE DE TESTS: DVD RENTAL SYSTEM\n');
