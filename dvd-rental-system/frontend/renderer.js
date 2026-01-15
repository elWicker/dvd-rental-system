// URL base de la API - Configurar aquí el dominio de Kubernetes
// Para Minikube con ingress: http://dvd-api.local
// Si estás usando port-forward: http://localhost:3000
const API_BASE_URL = 'http://dvd-api.local';

async function verNoDevueltos() {
  try {
    const res = await fetch(`${API_BASE_URL}/rentas/no-devueltos`);
    if (!res.ok) {
      throw new Error(`Error HTTP: ${res.status}`);
    }
    const data = await res.json();
    document.getElementById('salida').textContent = JSON.stringify(data, null, 2);
  } catch (error) {
    document.getElementById('salida').textContent = `Error: ${error.message}\n\nAsegúrate de que:\n1. El backend está desplegado en Kubernetes\n2. El dominio está configurado en /etc/hosts (Windows: C:\\Windows\\System32\\drivers\\etc\\hosts)\n3. Minikube ingress está habilitado y funcionando`;
    console.error('Error al obtener datos:', error);
  }
}
