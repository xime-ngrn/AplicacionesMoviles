# Matriz de pruebas

Marca: ✅ pasó · ❌ falló (enlaza el issue) · ⬜ sin probar · N/A no aplica. Las capturas van en `docs/capturas/android/` y `docs/capturas/ios/`, con un recuadro sobre lo relevante.

## Dispositivos

| Plataforma | Dispositivo | Real / simulador | Versión del sistema |
|---|---|---|---|
| Android | Samsung Galaxy A15 | Real | Android 16 |
| iOS | iPhone 15 Pro | Real | iOS 27.2.1 |

## Cuentas de prueba

| Alias | Rol | Uso |
|---|---|---|
| `usuario1` | Normal | Recibe avisos, edita su perfil |
| `usuario2` | Normal | Segundo destinatario; cambio de cuenta en el mismo teléfono |
| `admin` | Administradora (custom claim) | Panel de envío |

No escribir contraseñas en este archivo.

## Pruebas automáticas

| Suite | Herramienta | Resultado |
|---|---|---|
| App: temas, permisos, accesibilidad | `flutter test` | ✅ 22/22 (2026-11-29) |
| Reglas de Firestore | Emulador + `@firebase/rules-unit-testing` | ⬜ Paso 7 |
| Backend: autorización y destinatarios | `pytest` con dobles | ⬜ Paso 7 |

## Temas y permisos (Paso 0)

| ID | Escenario | Pasos | Esperado | Android | iOS |
|---|---|---|---|---|---|
| P-01 | Tema Guinda en modo claro | Ajustes → Guinda IPN → Claro | Barra guinda, texto legible | ✅ | ⬜ |
| P-02 | Tema Azul en modo oscuro | Ajustes → Azul ESCOM → Oscuro | Colores azules oscuros, texto legible | ✅ | ⬜ |
| P-03 | Modo del sistema y alto contraste | Cambiar tema/contraste del teléfono | La app lo sigue sin reiniciar | ✅ | ⬜ |
| P-04 | Cancelar la explicación | Activar notificaciones → Ahora no | No aparece el diálogo del sistema; aviso | ⬜ | ⬜ |
| P-05 | Conceder | Activar → Continuar → Permitir | "Notificaciones activadas" | ⬜ | ⬜ |
| P-06 | Rechazar | Activar → Continuar → No permitir | "Permiso rechazado", Intentar de nuevo y Abrir ajustes | ⬜ | ⬜ |
| P-07 | Rechazo permanente | Rechazar hasta que el sistema no pregunte | "Bloqueadas", Abrir ajustes funciona | ⬜ | ⬜ |
| P-08 | Revocar desde Ajustes | Conceder, apagar en Ajustes, volver | Aviso de revocación, la app no se cierra | ⬜ | ⬜ |
| P-09 | Texto grande | Tamaño de fuente máximo del sistema | Sin textos cortados ni encimados | ⬜ | ⬜ |
| P-10 | Lector de pantalla | TalkBack / VoiceOver | Botones con nombre; cambios anunciados | ⬜ | ⬜ |

## Autenticación (Paso 3)

| ID | Escenario | Esperado | Android | iOS |
|---|---|---|---|---|
| A-01 | Registro | Cuenta creada y perfil en `usuarios/{uid}` | ⬜ | ⬜ |
| A-02 | Ingreso con contraseña incorrecta | Mensaje claro, sin cerrar la app | ⬜ | ⬜ |
| A-03 | Restaurar sesión al reabrir | Entra directo con el mismo UID | ⬜ | ⬜ |
| A-04 | Cerrar sesión | Regresa al login; no quedan datos de la cuenta | ⬜ | ⬜ |
| A-05 | Recuperar contraseña | Llega el correo de restablecimiento | ⬜ | ⬜ |

## Perfil y autorización (pasos 4–6)

| ID | Escenario | Esperado | Android | iOS |
|---|---|---|---|---|
| R-01 | Consultar mi perfil | Muestra sólo mis datos | ⬜ | ⬜ |
| R-02 | Editar campos permitidos | Se guarda | ⬜ | ⬜ |
| R-03 | Autoasignarme `rol: admin` | **Rechazado** por reglas | ⬜ | ⬜ |
| R-04 | Leer el perfil de otra persona | **Rechazado** por reglas | ⬜ | ⬜ |
| R-05 | Usuario normal llama al endpoint de admin | `403` | ⬜ | ⬜ |
| R-06 | Admin ve la lista de usuarios | Sólo `uid`, nombre y correo | ⬜ | ⬜ |

## Notificaciones (pasos 8–10)

| ID | Escenario | Esperado | Android | iOS |
|---|---|---|---|---|
| N-01 | Enviar a un usuario | Sólo él lo recibe | ⬜ | ⬜ |
| N-02 | Enviar a varios | Lo reciben los elegidos | ⬜ | ⬜ |
| N-03 | Enviar a todos los autorizados | Lo reciben todos | ⬜ | ⬜ |
| N-04 | Permiso denegado | No hay notificación, pero el aviso está en la bandeja | ⬜ | ⬜ |
| N-05 | App en primer plano | Se muestra dentro de la app | ⬜ | ⬜ |
| N-06 | App en segundo plano | Notificación del sistema | ⬜ | ⬜ |
| N-07 | Abrir desde la notificación | Abre el aviso correcto | ⬜ | ⬜ |
| N-08 | Abrir con sesión inválida / otra cuenta | No muestra el contenido; pide sesión | ⬜ | ⬜ |
| N-09 | Sin red → reconexión | Historial visible sin red; se sincroniza al volver | ⬜ | ⬜ |
| N-10 | Reintentar el envío | No se duplica | ⬜ | ⬜ |
| N-11 | Renovación de token | El nuevo token se guarda | ⬜ | ⬜ |
| N-12 | Cambio de cuenta en el mismo teléfono | La cuenta nueva no recibe avisos de la anterior | ⬜ | ⬜ |
| N-13 | Token inválido | El backend lo marca y lo borra | ⬜ | ⬜ |

## Defectos encontrados

| Issue | Descripción | Estado |
|---|---|---|
| — | — | — |
