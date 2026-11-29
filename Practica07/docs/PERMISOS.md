# Permisos

## Declarados

| Plataforma | Archivo | Permiso / clave | Tipo | Para qué |
|---|---|---|---|---|
| Android | `app/src/main/AndroidManifest.xml` | `INTERNET` | Normal (no se pide) | Firebase y backend. Flutter sólo lo agrega en debug |
| Android 13+ | `app/src/main/AndroidManifest.xml` | `POST_NOTIFICATIONS` | En tiempo de ejecución | Mostrar notificaciones |
| iOS | `Runner/Info.plist` | `UIBackgroundModes`: `remote-notification`, `fetch` | Declaración | Recibir mensajes remotos en segundo plano |
| iOS | Xcode (Paso 11) | Capacidad *Push Notifications* (`aps-environment`) | Capacidad | Registrar el dispositivo en APNs |

En iOS el permiso de notificaciones no necesita texto `NS…UsageDescription`; el sistema muestra su propio diálogo.

## Cuándo se pide

Nunca al abrir la app. La tarjeta **Notificaciones** de la pantalla de inicio muestra el estado, y el diálogo del sistema aparece sólo cuando el usuario toca **Activar notificaciones** y confirma una explicación previa. En el Paso 8 el mismo flujo se ofrecerá después de iniciar sesión.

## Cómo responde la app

| Situación | Estado interno | Qué ve el usuario | Acciones |
|---|---|---|---|
| Nunca se ha pedido | `sinSolicitar` | "Notificaciones desactivadas" | Activar notificaciones |
| Toca "Ahora no" en la explicación (cancelación) | `sinSolicitar` | Aviso "Puedes activarlas cuando quieras" | Activar notificaciones |
| Concede | `concedido` | "Notificaciones activadas" | — |
| Rechaza o cierra el diálogo del sistema | `denegado` | "Permiso rechazado"; el historial sigue disponible | Intentar de nuevo · Abrir ajustes |
| Rechazo permanente / restringido (control parental) | `bloqueado` | "Notificaciones bloqueadas" | Abrir ajustes |
| iOS entrega silenciosa | `provisional` | "Entrega silenciosa" | Abrir ajustes |
| Lo quita desde Ajustes con la app abierta (revocación) | `denegado` / `bloqueado` | Aviso al volver: "Desactivaste las notificaciones…" | Según el estado |
| Plugin ausente o error del sistema | `noDisponible` | "Notificaciones no disponibles" + detalle | Reintentar |

Ningún caso lanza una excepción hacia la interfaz: `ControladorPermiso` convierte los errores en `noDisponible` (probado en `test/permiso_notificaciones_test.dart`).

Código: `lib/permisos/permiso_notificaciones.dart` y `lib/widgets/tarjeta_permiso_notificaciones.dart`.

## Cómo probar cada caso a mano

Paquete Android: `mx.ipn.escom.avisos_escom`.

| Caso | Android | iOS |
|---|---|---|
| Volver a "nunca pedido" | `adb shell pm revoke mx.ipn.escom.avisos_escom android.permission.POST_NOTIFICATIONS` y `adb shell pm clear-permission-flags mx.ipn.escom.avisos_escom android.permission.POST_NOTIFICATIONS user-set user-fixed`, luego borrar datos de la app | Desinstalar y reinstalar la app |
| Rechazar | Elegir "No permitir" | Elegir "No permitir" |
| Rechazo permanente | Rechazar dos veces | Un solo rechazo ya es permanente |
| Revocar | Ajustes → Apps → Avisos ESCOM → Notificaciones → apagar, y volver a la app | Ajustes → Avisos ESCOM → Notificaciones → apagar, y volver a la app |
| Android 12 o menor | Las notificaciones vienen activas; apagarlas desde Ajustes da `denegado` | — |

Registrar el resultado de cada caso en [MATRIZ_PRUEBAS.md](MATRIZ_PRUEBAS.md) (filas P-04 a P-08).
