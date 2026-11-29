# Scrum: Práctica 07

El backlog vive en **GitHub Projects**. Este archivo guarda el registro del Sprint y el texto de las historias para crearlas como issues. Los puntos son estimación relativa (1, 2, 3, 5, 8): **no son horas ni calificación individual**.

## Sprint 1 (27 nov – 29 nov 2026)

**Objetivo del Sprint:** Inicializar el repositorio, configurar temas, permisos de aplicación y configuración inicial del repositorio para su uso con SCRUM.

**Trabajo seleccionado:** HU-11 a HU-12.

**Revisión del incremento:** El proyecto, inicialmente de la [Práctica 02](Practica02/README.md), queda listo y configurado para su re-implementación y mejora, correspondiente a los objetivos de la [Prática 07](Practica07/README.md).

**Retrospectiva, una mejora:** La documentación debe ser completa y seguir de acuerdo a los requerimientos de las aplicaciones y el entorno disponible, tanto en Android como en iOS.

## Historias

| ID | Historia | Prioridad | Puntos | Estado |
|---|---|---|---|---|
| HU-01 | Registro con correo y contraseña | Alta | 3 | ⬜ |
| HU-02 | Iniciar, restaurar y cerrar sesión | Alta | 3 | ⬜ |
| HU-03 | Recuperar contraseña | Media | 1 | ⬜ |
| HU-04 | Ver y editar mi perfil | Alta | 3 | ⬜ |
| HU-05 | Rol de administradora asignado desde un entorno confiable | Alta | 3 | ⬜ |
| HU-06 | Reglas que rechazan autoasignación y acceso a otros perfiles | Alta | 5 | ⬜ |
| HU-07 | Recibir notificaciones push en mi cuenta | Alta | 5 | ⬜ |
| HU-08 | Enviar un aviso a uno, varios o todos | Alta | 5 | ⬜ |
| HU-09 | Resultados por destinatario sin duplicados | Media | 3 | ⬜ |
| HU-10 | Bandeja de avisos sin conexión y apertura desde la notificación | Alta | 3 | ⬜ |
| HU-11 | Temas institucionales y controles accesibles | Media | 2 | ✅ |
| HU-12 | Decidir si activo notificaciones sin que la app falle | Alta | 2 | ✅ |
| HU-13 | CI con análisis, pruebas y reglas sin credenciales | Alta | 3 | ⬜ |
| HU-14 | Ejecutar y documentar en iOS | Alta | 5 | ⬜ |
| HU-15 | Documentación ES/EN, matriz y evidencias | Alta | 3 | ⬜ |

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
