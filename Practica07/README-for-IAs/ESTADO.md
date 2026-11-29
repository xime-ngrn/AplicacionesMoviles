# Estado

**Última actualización:** 29 de noviembre de 2026 · **Sprint actual:** cierre del Sprint 1 (PR de #17); sigue el Sprint 2.

## Hecho

| Sprint | Qué | Verificación |
|---|---|---|
| 1 | Proyecto Flutter `app/` (Android minSdk 24, iOS 15.0) | `flutter create` + configuración manual de `minSdk` |
| 1 | Temas Guinda/Azul, modo sistema/claro/oscuro, alto contraste | `test/tema_test.dart` (contraste ≥ 4.5:1 y ≥ 7:1) |
| 1 | Permiso de notificaciones con todos sus estados | `test/permiso_notificaciones_test.dart` |
| 1 | Pantallas Inicio y Ajustes con controles accesibles | `test/widget_test.dart` (guías de Flutter: tamaño táctil, etiquetas, contraste de texto) |
| 1 | `INTERNET`, `POST_NOTIFICATIONS`, `UIBackgroundModes` | Revisión de `AndroidManifest.xml` e `Info.plist` |
| 1 | Firebase CLI 15.37.0 y FlutterFire CLI 1.5.0 | `firebase --version`, `flutterfire --version` |
| 1 | Documentación inicial, plantillas de PR/issues y CI | CI en verde en GitHub ([ejecución](https://github.com/xime-ngrn/AplicacionesMoviles/actions/runs/46308956483)) |
| 1 | GitHub Project público con Status, Prioridad, Estimación e Iteración (Sprints de un día) | [Project #1](https://github.com/users/xime-ngrn/projects/1), ligado al repositorio |
| 1 | Issues #2–#16 (HU-01 a HU-15) y tarea #17 | Etiquetas `story` y `practica-07`; HU-11 y HU-12 cerradas en el Sprint 1 |
| 1 | Ruleset de `main`: PR, 1 aprobación, check "Flutter analyze + test", sin borrado ni *force push* | *Settings → Rules → Rulesets* |
| 1 | Colaborador para revisar los PR | AlexanderSanchezGarcia (escritura) |

Resultado: `flutter analyze` → *No issues found*; `flutter test` → **22/22**.

## Errores detectados y correcciones

| Fecha | Dónde | Problema | Corrección |
|---|---|---|---|
| 2026-11-29 | `permission_handler` (Android) | Consultar el estado no distingue "nunca pedido" de "rechazado" ni detecta el rechazo permanente | Se guarda si ya se pidió (`shared_preferences`) y el estado "denegado" ofrece reintentar **y** abrir Ajustes |
| 2026-11-29 | Entorno | `flutterfire` no quedaba en el PATH | Se agregó `%LOCALAPPDATA%\Pub\Cache\bin` al PATH del usuario |
| 2026-11-29 | Entorno | Los emuladores de firebase-tools 15 exigen JDK 21; hay JDK 17 | Instalar JDK 21 (ver la fila siguiente) |
| 2026-11-29 | Entorno | El instalador de Oracle JDK 21 bajó con 0 bytes (las actualizaciones de JDK 21 ya piden cuenta de Oracle) y el PATH del sistema pone primero el JDK 17 (`javapath`) | Se instaló Temurin 21.0.13.1 (zip verificado con SHA-256) en `D:\Java`, `JAVA_HOME` de usuario y perfil de PowerShell que antepone `%JAVA_HOME%\bin`; el emulador de Firestore arrancó bien |
| 2026-11-29 | Compilación Android | `permission_handler_android` 14.1.1 exige `compileSdk` 37 (AGP 9.1.0 llega a 36) y la compilación incremental de Kotlin falla porque el Pub Cache está en `C:` y el proyecto en `D:` | `permission_handler` ^12.0.3 (android 13.0.1, compileSdk 35; apple sigue en 9.6.5) y `kotlin.incremental=false` en `android/gradle.properties`, igual que en la P4 |
| 2026-11-29 | GitHub | El commit del Sprint 1 (`879dfe1`) entró directo a `main`, sin PR | Se creó el ruleset de `main`; desde #17 todo entra por PR con revisión y CI |
