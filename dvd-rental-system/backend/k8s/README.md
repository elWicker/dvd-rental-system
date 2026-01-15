# Despliegue en Kubernetes

Este directorio contiene todos los manifiestos de Kubernetes necesarios para desplegar el sistema de renta de DVD en un cluster de Kubernetes (Minikube).

##  Prerequisitos

1. **Minikube instalado y corriendo**
   - Descarga: https://minikube.sigs.k8s.io/docs/start/
   - Instalación en Windows: `choco install minikube` o descargar el ejecutable
   - Verificar: `minikube version`

2. **kubectl instalado**
   - Ya viene incluido con Minikube
   - Verificar: `kubectl version`

3. **Docker instalado**
   - Necesario para construir las imágenes
   - Minikube incluye Docker internamente

##  Pasos de corrida

### 1. Iniciar Minikube

```bash
minikube start
```

### 2. Habilitar Ingress

```bash
minikube addons enable ingress
```

Esto habilita el controlador de Ingress de Nginx en Minikube.

### 3. Construir la Imagen Docker

Primero, necesitas configurar Docker para usar el entorno de Minikube:

**Linux/Mac:**
```bash
eval $(minikube docker-env)
cd ..  # Desde el directorio k8s
docker build -t dvd-api:latest -f Dockerfile .
```

**Windows PowerShell:**
```powershell
& minikube docker-env | Invoke-Expression
cd ..  # Desde el directorio k8s
docker build -t dvd-api:latest -f Dockerfile .
```

### 4. Desplegar la Aplicación

Puedes usar el script automatizado o aplicar los manifiestos manualmente:

**Opción A: Script automatizado (Linux/Mac)**
```bash
cd k8s
chmod +x deploy.sh
./deploy.sh
```

**Opción B: Script automatizado (Windows PowerShell)**
```powershell
cd k8s
.\deploy.ps1
```

**Opción C: Manual**
```bash
cd k8s
kubectl apply -f .
```

### 5. Configurar el Dominio Local

Obtén la IP de Minikube:
```bash
minikube ip
```

Agrega esta línea al archivo hosts:

**Linux/Mac:** `/etc/hosts`
**Windows:** `C:\Windows\System32\drivers\etc\hosts`

```
<MINIKUBE_IP>  dvd-api.local
```

Por ejemplo:
```
192.168.49.2  dvd-api.local
```

**Nota:** En Windows, necesitas ejecutar el editor de texto como Administrador para editar el archivo hosts.

### 6. Importar la Base de Datos (Opcional)

Si necesitas importar el archivo `restore.sql`:

1. Obtén el nombre del pod de PostgreSQL:
```bash
kubectl get pods -l app=postgres
```

2. Copia el archivo al pod:
```bash
kubectl cp ../restore.sql <pod-name>:/tmp/restore.sql
```

3. Ejecuta el script SQL:
```bash
kubectl exec -it <pod-name> -- psql -U postgres -d dvdrental -f /tmp/restore.sql
```

### 7. Verificar el Despliegue

```bash
# Ver todos los recursos
kubectl get all

# Ver el estado del Ingress
kubectl get ingress

# Ver los logs del backend
kubectl logs -l app=api

# Ver los logs de PostgreSQL
kubectl logs -l app=postgres
```

### 8. Probar la API

Una vez configurado el dominio, prueba la API:

```bash
curl http://dvd-api.local/
```

Deberías ver: `🎬 API Renta de DVD funcionando`

## 🔧 Archivos de Configuración

- `postgres-*.yaml`: Configuración de PostgreSQL (ConfigMap, Secret, PVC, Deployment, Service)
- `api-*.yaml`: Configuración del Backend API (ConfigMap, Secret, Deployment, Service)
- `ingress.yaml`: Configuración del Ingress para exponer la API a través del dominio
- `kustomization.yaml`: Archivo de Kustomize para aplicar todos los recursos

## Conectar el Cliente de Escritorio

1. Actualiza el archivo `frontend/renderer.js` con la URL correcta:
```javascript
const API_BASE_URL = 'http://dvd-api.local';
```

2. Inicia el cliente de escritorio:
```bash
cd frontend
npm install
npm start
```

El cliente se conectará automáticamente al backend a través del dominio `dvd-api.local`.
 
## Comandos Útiles

```bash
# Ver pods
kubectl get pods

# Ver servicios
kubectl get svc

# Ver ingress
kubectl get ingress

# Ver logs de un pod específico
kubectl logs <pod-name>

# Ejecutar un comando en un pod
kubectl exec -it <pod-name> -- /bin/sh

# Escalar el backend
kubectl scale deployment api-deployment --replicas=3

# Eliminar todo
kubectl delete -f .

# Ver eventos
kubectl get events --sort-by='.lastTimestamp'
```

##  Solución de Problemas

### El Ingress no funciona
- Verifica que el addon está habilitado: `minikube addons list`
- Verifica que el Ingress tiene una IP asignada: `kubectl get ingress`

### No puedo acceder al dominio
- Verifica que el archivo hosts está configurado correctamente
- Verifica que la IP de Minikube es correcta: `minikube ip`
- En Windows, asegúrate de que el archivo hosts no tiene extensión `.txt`

### Los pods no inician
- Verifica los logs: `kubectl logs <pod-name>`
- Verifica los eventos: `kubectl describe pod <pod-name>`
- Verifica que la imagen Docker está construida: `docker images | grep dvd-api`

### Error de conexión a la base de datos
- Verifica que PostgreSQL está corriendo: `kubectl get pods -l app=postgres`
- Verifica las variables de entorno: `kubectl describe deployment api-deployment`

## Reiniciar el Despliegue

Si necesitas reiniciar todo:

```bash
kubectl delete -f .
# Espera unos segundos
kubectl apply -f .
```

