# Scrum: Práctica 07

El backlog vive en [GitHub Projects](https://github.com/users/xime-ngrn/projects/1). Este archivo guarda el registro de cada Sprint y el texto de las historias (issues #2–#16). Los puntos son estimación relativa (1, 2, 3, 5, 8): **no son horas ni calificación individual**.

A partir del 30 de noviembre los Sprints duran **un día** para alcanzar la entrega del 3 de diciembre.

## Sprint 1 (27 – 29 nov 2026) · cerrado

**Objetivo del Sprint:** Inicializar el repositorio, configurar temas, permisos de aplicación y configuración inicial del repositorio para su uso con SCRUM.

**Trabajo seleccionado:** HU-11 (#12), HU-12 (#13) y configuración del backlog, Sprints y protección de `main` (#17).

**Revisión del incremento:** El proyecto, inicialmente de la [Práctica 02](../../Practica02/README.md), queda listo y configurado para su re-implementación y mejora, correspondiente a los objetivos de la [Práctica 07](../README.md). El incremento de HU-11 y HU-12 entró directo a `main` en `879dfe1`, antes de que existiera la protección; la configuración de GitHub (#17) entra por el primer PR revisado y, desde el Sprint 2, todo entra por PR.

**Retrospectiva, una mejora:** La documentación debe ser completa y seguir de acuerdo a los requerimientos de las aplicaciones y el entorno disponible, tanto en Android como en iOS.

## Sprint 2 (lunes 30 nov)

**Objetivo del Sprint:** Una persona puede registrarse, iniciar, restaurar y cerrar sesión, recuperar su contraseña y editar su perfil en Firebase, y la administradora recibe su rol desde un entorno confiable.

**Trabajo seleccionado:** HU-01 a HU-05 (#2–#6) · 13 puntos.

**Revisión del incremento:** _al cierre_

**Retrospectiva, una mejora:** _al cierre_

## Sprint 3 (martes 1 dic)

**Objetivo del Sprint:** Las reglas de Firestore y el backend rechazan los accesos indebidos con pruebas automáticas en CI, y cada cuenta registra su dispositivo para recibir notificaciones push.

**Trabajo seleccionado:** HU-06, HU-07 y HU-13 (#7, #8, #14) · 13 puntos.

**Revisión del incremento:** _al cierre_

**Retrospectiva, una mejora:** _al cierre_

## Sprint 4 (miércoles 2 dic)

**Objetivo del Sprint:** La administradora envía avisos a uno, varios o todos desde la app y ve el resultado por destinatario; cada usuario consulta su bandeja sin conexión, en Android e iOS.

**Trabajo seleccionado:** HU-08, HU-09, HU-10 y HU-14 (#9, #10, #11, #15) · 16 puntos.

**Revisión del incremento:** _al cierre_

**Retrospectiva, una mejora:** _al cierre_

## Sprint 5 (jueves 3 dic)

**Objetivo del Sprint:** La práctica queda entregada con documentación ES/EN, matriz de pruebas y evidencias de Android e iOS.

**Trabajo seleccionado:** HU-15 (#16) y lo que quede pendiente · 3 puntos.

**Revisión del incremento:** _al cierre_

**Retrospectiva, una mejora:** _al cierre_

## Historias

| ID | Issue | Historia | Prioridad | Puntos | Sprint | Estado |
|---|---|---|---|---|---|---|
| HU-01 | #2 | Registro con correo y contraseña | Alta | 3 | 2 | ⬜ |
| HU-02 | #3 | Iniciar, restaurar y cerrar sesión | Alta | 3 | 2 | ⬜ |
| HU-03 | #4 | Recuperar contraseña | Media | 1 | 2 | ⬜ |
| HU-04 | #5 | Ver y editar mi perfil | Alta | 3 | 2 | ⬜ |
| HU-05 | #6 | Rol de administradora asignado desde un entorno confiable | Alta | 3 | 2 | ⬜ |
| HU-06 | #7 | Reglas que rechazan autoasignación y acceso a otros perfiles | Alta | 5 | 3 | ⬜ |
| HU-07 | #8 | Recibir notificaciones push en mi cuenta | Alta | 5 | 3 | ⬜ |
| HU-08 | #9 | Enviar un aviso a uno, varios o todos | Alta | 5 | 4 | ⬜ |
| HU-09 | #10 | Resultados por destinatario sin duplicados | Media | 3 | 4 | ⬜ |
| HU-10 | #11 | Bandeja de avisos sin conexión y apertura desde la notificación | Alta | 3 | 4 | ⬜ |
| HU-11 | #12 | Temas institucionales y controles accesibles | Media | 2 | 1 | ✅ |
| HU-12 | #13 | Decidir si activo notificaciones sin que la app falle | Alta | 2 | 1 | ✅ |
| HU-13 | #14 | CI con análisis, pruebas y reglas sin credenciales | Alta | 3 | 3 | ⬜ |
| HU-14 | #15 | Ejecutar y documentar en iOS | Alta | 5 | 4 | ⬜ |
| HU-15 | #16 | Documentación ES/EN, matriz y evidencias | Alta | 3 | 5 | ⬜ |

Tarea fuera de historias: #17 Backlog config, Sprints y Main branch protection (Sprint 1, 2 puntos).

### Criterios de aceptación

**HU-01** Como estudiante quiero registrarme con mi correo para tener una cuenta.
- Dado un correo válido y una contraseña de 6+ caracteres, se crea la cuenta y el documento `usuarios/{uid}`.
- Si el correo ya existe o es inválido, veo un mensaje claro.

**HU-02** Como usuario quiero que la app recuerde mi sesión.
- Al reabrir la app entro sin escribir de nuevo mis datos.
- Al cerrar sesión regreso al login y no quedan datos de mi cuenta en pantalla.

**HU-03** Como usuario quiero recuperar mi contraseña.
- Escribo mi correo y recibo el enlace de restablecimiento; si falla, veo el motivo.

**HU-04** Como usuario quiero ver y editar mi perfil.
- Sólo puedo cambiar los campos permitidos; el rol se ve pero no se edita.

**HU-05** Como administradora quiero que mi rol lo asigne alguien de confianza.
- El rol se asigna con un script del Admin SDK en la PC; la app no tiene contraseña maestra ni forma de cambiar roles.

**HU-06** Como responsable de seguridad quiero que las reglas protejan los datos.
- Un intento real de autoasignarse `admin` y de leer otro perfil son rechazados (captura y prueba en emulador).

**HU-07** Como usuario quiero recibir avisos en mi teléfono.
- El token se guarda por cuenta, se renueva y se borra al cerrar sesión.
- Otra cuenta en el mismo teléfono no recibe avisos de la anterior.

**HU-08** Como administradora quiero enviar avisos.
- Elijo uno, varios o todos, escribo título y cuerpo, y el backend verifica mi identidad y rol.

**HU-09** Como administradora quiero saber a quién le llegó.
- Veo el resultado por destinatario; reintentar no duplica el aviso; "aceptado por FCM" no se muestra como "leído".

**HU-10** Como usuario quiero consultar mis avisos aunque no tenga red.
- La bandeja se ve sin conexión y se sincroniza al volver; al tocar una notificación se abre el aviso sólo si es de mi sesión.

**HU-11** Como usuario quiero elegir el tema Guinda IPN o Azul ESCOM y el modo claro u oscuro.
- La elección se recuerda; los controles cumplen tamaño táctil, etiquetas y contraste.

**HU-12** Como usuario quiero decidir si activo las notificaciones.
- Se piden sólo cuando las activo; cancelar, rechazar o revocar no cierra la app y el historial sigue disponible.

**HU-13** Como desarrolladora quiero CI en cada PR.
- Corre `flutter analyze`, `flutter test`, pruebas de reglas y del backend sin credenciales privadas.

**HU-14** Como evaluador quiero ver la app en iOS.
- Se documenta la Mac usada, si fue dispositivo o simulador y qué se pudo verificar.

**HU-15** Como evaluador quiero documentación reproducible.
- README ES/EN, matriz con evidencias de Android e iOS, guía de reproducción de mensajes y uso de IA.
