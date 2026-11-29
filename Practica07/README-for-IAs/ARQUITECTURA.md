# Arquitectura

> Estado: **propuesta** del Paso 0. Cada sección se confirma o corrige en el paso indicado.

## Vista general

```mermaid
flowchart LR
  subgraph Movil["App Flutter (Android / iOS)"]
    UI[Pantallas] --> Ctl[Controladores<br/>ChangeNotifier]
    Ctl --> Auth[firebase_auth]
    Ctl --> FS[cloud_firestore<br/>caché offline]
    Ctl --> Msg[firebase_messaging<br/>+ notificaciones locales]
    Ctl --> HTTP[Cliente HTTP]
  end

  subgraph Firebase["Firebase (plan Spark)"]
    FA[Authentication]
    DB[(Firestore<br/>+ reglas)]
    FCM[Cloud Messaging]
  end

  subgraph Docker["Backend confiable (Docker)"]
    API[Flask API<br/>reutilizada de la P2] --> SDK[firebase-admin]
  end

  Script[asignar_admin.py<br/>se ejecuta en la PC] --> SDK
  APNs[(APNs)]

  Auth --> FA
  FS <--> DB
  HTTP -- "ID token (Bearer)" --> API
  SDK -- "verify_id_token<br/>custom claims" --> FA
  SDK --> DB
  SDK -- "HTTP v1" --> FCM
  FCM -- Android --> Msg
  FCM --> APNs -- iOS --> Msg
```

## Capas de la app

| Carpeta | Responsabilidad | Estado |
|---|---|---|
| `lib/app/` | `MaterialApp`, temas, ajustes locales | ✅ Paso 0 |
| `lib/permisos/` | Permiso de notificaciones (interfaz + implementación + controlador) | ✅ Paso 0 |
| `lib/pantallas/`, `lib/widgets/` | Interfaz | Inicio y Ajustes provisionales |
| `lib/sesion/` | Auth: registro, login, restaurar, cerrar, recuperar | Paso 3 |
| `lib/datos/` | Repositorios de Firestore (perfil, bandeja, dispositivos) | Pasos 4, 8, 10 |
| `lib/avisos/` | FCM: token, primer/segundo plano, apertura | Paso 8 |
| `lib/admin/` | Panel de envío y lista de usuarios (vía backend) | Paso 10 |

Patrón: cada servicio de plataforma (permisos, Auth, FCM) se esconde detrás de una **interfaz** para probar los controladores con dobles de prueba, como ya se hace con `FuentePermiso`.

## Modelo de datos (propuesta, Paso 4)

| Ruta | Quién escribe | Quién lee | Campos |
|---|---|---|---|
| `usuarios/{uid}` | Dueño (campos permitidos) | Dueño | `nombre`, `carrera`, `semestre`, `creado`, `actualizado` |
| `usuarios/{uid}` campo `rol` | Sólo backend | Dueño | Copia informativa del claim; la fuente de verdad es el **custom claim** |
| `usuarios/{uid}/dispositivos/{id}` | Dueño | Backend | `token`, `plataforma`, `actualizado` |
| `usuarios/{uid}/bandeja/{avisoId}` | Backend; el dueño sólo `leidoEn` | Dueño | `titulo`, `cuerpo`, `creado`, `leidoEn` |
| `notificaciones/{avisoId}` | Sólo backend | Admin | `titulo`, `cuerpo`, `autorUid`, `destinatarios`, `creado`, `resumen` |
| `notificaciones/{avisoId}/resultados/{uid}` | Sólo backend | Admin | `estadoFcm`, `error`, `intentos` |

- El admin no lee perfiles completos: obtiene la lista de destinatarios (`uid`, `nombre`, `correo`) desde `GET /api/usuarios`.
- "Aceptado por FCM" (`resultados.estadoFcm`) y "leído por el usuario" (`bandeja.leidoEn`) son datos distintos.
- El backend usa Admin SDK, que no pasa por las reglas; la app siempre pasa por ellas.

## Flujos

**Asignar administradora (Paso 5):** desde la PC, `python asignar_admin.py correo@...` → `auth.set_custom_user_claims(uid, {"admin": True})` → la app refresca el token con `getIdTokenResult(true)`.

**Enviar aviso (pasos 9–10):**
1. El panel genera un `avisoId` (UUID) y llama `POST /api/notificaciones` con el ID token.
2. El backend verifica token y claim `admin`; si `notificaciones/{avisoId}` ya existe, regresa el resultado guardado (sin duplicar).
3. Escribe `notificaciones/{avisoId}` y la `bandeja` de cada destinatario **antes** de enviar.
4. Envía por FCM a los tokens de cada destinatario con `data: {avisoId}` y título/cuerpo genéricos.
5. Guarda el resultado por destinatario y borra los tokens inválidos (`UNREGISTERED`, `INVALID_ARGUMENT`).

**Abrir un aviso (Paso 8):** al tocar la notificación, la app valida que haya sesión y que `usuarios/{uidActual}/bandeja/{avisoId}` exista; si no, abre la bandeja sin mostrar el contenido.

**Cambio de cuenta (Paso 8):** al cerrar sesión se borra el documento del dispositivo y se llama `deleteToken()`; la nueva cuenta registra un token nuevo.

## Contrato del endpoint de envío (borrador, Paso 9)

```http
POST /api/notificaciones
Authorization: Bearer <Firebase ID token con claim admin>
Content-Type: application/json

{ "avisoId": "uuid-v4", "titulo": "…", "cuerpo": "…",
  "destinatarios": { "tipo": "uno|varios|todos", "uids": ["…"] } }
```

| Código | Cuándo |
|---|---|
| `201` | Aviso creado y enviado; cuerpo con resultados por destinatario |
| `200` | El `avisoId` ya existía; regresa el resultado guardado |
| `400` | Validación (título/cuerpo vacíos o largos, destinatarios inválidos) |
| `401` / `403` | Token ausente o inválido / usuario sin claim `admin` |
