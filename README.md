# WhatsApp CRM

A new Flutter project.

## Getting Started

FlutterFlow projects are built to run on the Flutter _stable_ release.
# WA-CRM-MVP


# WA CRM — Postman & OpenAPI Evidence

Este repositorio/paquete contiene la **colección de Postman** (que ya tienes) y dos evidencias clave:
- `openapi.yaml`: especificación OpenAPI 3.0 de los endpoints básicos.
- `README.md`: guía para importar, configurar y ejecutar las pruebas.

> **Tip:** Antes de compartir, reemplaza credenciales reales por valores dummy y usa variables de entorno.

---

## 1) Importar colección y entorno en Postman

1. Abre **Postman**.
2. Ve a **File → Import** y selecciona:
   - `CRM WhatsApp.postman_collection.json`
   - `WA CRM.postman_environment.json`
3. Selecciona el **Environment** importado (arriba a la derecha en Postman).

### Variables de entorno recomendadas
- `base_url` → `https://api.miapp.com` (o `http://localhost:8000`)
- `email` → `user@example.com`
- `password` → `secret123`
- `access_token` → (vacío; se completa tras el login)

---

## 2) Flujo de ejecución (paso a paso)

1. Ejecuta **Auth → Login User** (`POST {{base_url}}/auth/login`).
2. El **Test** del request guardará el token:
   - `pm.environment.set('access_token', json.access_token);`
3. Ejecuta:
   - **System → Check Documentation Access** (`GET {{base_url}}/api/documentation-access-check/`)
   - **System → Get System Information** (`GET {{base_url}}/api/info/`)
4. Verifica que las respuestas sean **200 OK**.

---

## 3) Headers comunes

A nivel de **Collection**, puedes agregar un **Pre-request Script** para inyectar el header:

```js
const token = pm.environment.get('access_token');
if (token) {
  pm.request.headers.upsert({ key: 'Authorization', value: `Bearer ${token}` });
}
```

También define el header:
```
Content-Type: application/json
```

