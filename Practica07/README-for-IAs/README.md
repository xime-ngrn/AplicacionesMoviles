# README for IAs

Contexto para asistentes de IA y revisores que trabajen en la Práctica 07.

| Archivo | Contenido |
|---|---|
| [ARQUITECTURA.md](ARQUITECTURA.md) | Componentes móvil/servidor, modelo de datos y flujos |
| [DECISIONES.md](DECISIONES.md) | Decisiones tomadas, alternativas y motivo |
| [ESTADO.md](ESTADO.md) | Qué está hecho, qué falta y errores detectados |
| [LIMITACIONES.md](LIMITACIONES.md) | Restricciones de plataforma, cuotas y lo que no se pudo verificar |

## Reglas para trabajar en este proyecto

- Código, comentarios e interfaz en **español**; títulos y descripciones de PR en **inglés**.
- La autoría es individual: la alumna programa y entiende cada cambio.
- **Nunca** subir secretos: llaves de cuenta de servicio, llave APNs, `.env`, `firebase_options.dart`, `google-services.json`, `GoogleService-Info.plist`.
- La autorización vive en el **servidor y en las reglas de Firestore**. Ocultar botones no es autorización.
- Pedir permisos sólo cuando se necesita la función y manejar cancelación, rechazo, revocación y recurso no disponible.
- Actualizar `ESTADO.md` y la documentación en el mismo PR que el cambio.
- Antes de dar algo por terminado: `flutter analyze` y `flutter test` en `app/`.
