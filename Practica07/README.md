# PRACTICA 07 
### Avisos ESCOM

#### Moreno Noguerón Ximena
#### 2024630201
#### 7CV4 - Desarrollo de Aplicaciones Móviles Nativas
#### Profesor Gabriel Hurtado Avilés
#### Fecha de entrega: 3 de diciembre de 2026

---

## Desarrollo de una aplicación que consuma servicios de la nube

> App Flutter para Android e iOS que continúa el sistema de usuarios con roles de la Práctica 2: autenticación con Firebase, perfiles en Firestore, rol administrador asignado desde un backend confiable y avisos push con FCM enviados desde un panel del administrador.

## Objetivo

Ampliar una aplicación con autenticación, perfiles, autorización de usuarios y administradores, datos en la nube y notificaciones push, conservando sus funciones y separando lo reutilizado de lo nuevo.

---

## Requisitos

> Se requieren especificaciones de Hardware para instalar el IDE de Andorid Studio, que nos permitirá desarrollar aplicaciones móviles.

### Hardware (requisitos mínimos)
- Windows 10 de 64bits.
- 8GB de RAM.
- 8GB de espacio libre sin emulador, con emulador 16GB.

### IDE y Versionado
- Android Studio
- Git

### Herramientas Adicionales
- Java Development Kit (JDK)
- Maven
- GitHub
- Flutter
- Node.js
- Docker

<small>Conoce más en: [Cómo instalar Android Studio](https://developer.android.com/studio/install?hl=es-419)</small>

---

## Tecnología y versiones

| Herramienta | Versión |
|---|---|
| Flutter / Dart | 3.47.2 / 3.13.2 |
| Android | minSdk 24 (Android 7.0), compile/target 36, AGP 9.1.0, Kotlin 2.4.0, Gradle 9.3.1, JDK 17 |
| iOS | Deployment target 15.0, Swift Package Manager |
| Firebase CLI / FlutterFire CLI | 15.37.0 / 1.5.0 |
| Node.js / Docker | 24.18.0 / 29.7.2 |

| Paquete | Versión | Uso |
|---|---|---|
| `permission_handler` | 12.0.3 (android 13.0.1, apple 9.6.5) | Estado y solicitud del permiso de notificaciones |
| `shared_preferences` | 2.5.6 | Tema y modo guardados en el dispositivo |
| `flutter_localizations` | SDK | Textos de Material en español |

Los paquetes de Firebase se agregan en los pasos 2–8 y se registran aquí.

---

### Requisitos de ejecución

**Android:** Flutter 3.47.2, Android Studio con SDK 36 y un teléfono con Android 7.0 o superior.

```bash
cd Practica07/app
flutter pub get
flutter run
```

**iOS:** requiere macOS con Xcode y un iPhone/simulador con iOS 15 o superior.

```bash
cd Practica07/app
flutter pub get
flutter run -d <id-del-iphone-o-simulador>
```

**Pruebas:**

```bash
cd Practica07/app
flutter analyze
flutter test
```

---

## Estructura

    Practica07/
    ├── README.md              <- este archivo (ES/EN)
    ├── README-for-IAs/        <- arquitectura, decisiones, estado y limitaciones
    ├── docs/                  <- permisos, matriz de pruebas, Scrum, capturas
    └── app/                   <- app Flutter (Android + iOS)
        └── lib/
            ├── main.dart
            ├── app/           <- MaterialApp, temas y ajustes
            ├── permisos/      <- permiso de notificaciones
            ├── pantallas/     <- inicio y ajustes
            └── widgets/

---

## Desarrollo

### Temas y accesibilidad

- **Guinda IPN** (`#6C1D45`) y **Azul ESCOM** (`#005A9C`), reutilizados de la Práctica 4, con `ColorScheme.fromSeed` en variante *fidelity* para conservar el tono institucional.
- Modo **sistema, claro u oscuro**, elegido en *Ajustes* y guardado en el dispositivo.
- Variante de **alto contraste** cuando el sistema la pide (relación ≥ 7:1, comprobada en `test/tema_test.dart`).
- Áreas táctiles de 48 dp, etiquetas para lectores de pantalla y texto que respeta el tamaño del sistema. Las guías de accesibilidad de Flutter se verifican en `test/widget_test.dart`.

### Permisos

| Plataforma | Permiso | Cuándo se pide |
|---|---|---|
| Android | `INTERNET` | No se pide (normal) |
| Android 13+ | `POST_NOTIFICATIONS` | Al tocar "Activar notificaciones", después de una explicación |
| iOS | Notificaciones (`UNUserNotificationCenter`) | Igual que en Android |
| iOS | `UIBackgroundModes`: `remote-notification`, `fetch` | Declarado en `Info.plist` |

La app maneja cancelación, rechazo, bloqueo, revocación desde Ajustes y recurso no disponible sin cerrarse. Detalle y forma de probar cada caso en [docs/PERMISOS.md](docs/PERMISOS.md).

### Reutilizado y nuevo

| Origen | Qué se reutiliza | Cómo queda en la P7 |
|---|---|---|
| Práctica 2 | Sistema de usuarios: registro, login, perfil, roles admin/user, CRUD del admin | Mismas funciones con Firebase Auth, Firestore y custom claims |
| Práctica 2 / 5 | Backend Flask dockerizado | Backend confiable con Admin SDK para roles y envío de avisos |
| Práctica 4 | Temas Guinda/Azul y ajustes guardados | `lib/app/tema.dart` y `lib/app/ajustes.dart` |
| Nuevo | Notificaciones push, panel de envío, historial, reglas de seguridad, permisos | HU-04 a HU-10 (Sprints 2–4) |

### Pruebas

Matriz de pruebas en [docs/MATRIZ_PRUEBAS.md](docs/MATRIZ_PRUEBAS.md). 

### Gestión del proyecto

- **Backlog:** [GitHub Project "Práctica 07 · Avisos ESCOM"](https://github.com/users/xime-ngrn/projects/1) con historias de usuario (issues #2–#16), criterios de aceptación, prioridad, estimación relativa, estado e iteración. El registro de cada Sprint está en [docs/SCRUM.md](docs/SCRUM.md).
- **Sprints de un día**, del 30 de noviembre al 3 de diciembre, para alcanzar la fecha de entrega. El Sprint 1 (27–29 nov) cubrió la configuración inicial.
- **Flujo de trabajo:** una rama por propósito (`chore/…`, `feat/…`, `test/…`, `docs/…`) → PR con título y descripción en inglés (problema, cambio, forma de prueba, evidencia visual e issue vinculado) → CI → revisión de otra persona → integración.
- **Protección de `main`:** un *ruleset* exige PR, una aprobación (se descarta si llegan cambios nuevos) y el check "Flutter analyze + test"; no permite borrar la rama ni hacer *force push*. El autor no puede aprobar su propio PR.
- **CI:** [Practica07 CI](../.github/workflows/practica07.yml) corre `flutter analyze` y `flutter test` en cada PR que toca `Practica07/`, sin credenciales privadas.

### Uso de herramientas de IA

| Herramienta | Tareas asistidas | Cómo se verificó |
|---|---|---|
| Claude Code (Claude Opus 5.5) | Configuración del entorno, código de temas y permisos, pruebas automáticas, borradores de la documentación y del plan; backlog en GitHub Projects y protección de `main` con `gh` | `flutter analyze`, `flutter test` (22 pruebas), revisión del Project y del ruleset en GitHub |

Errores detectados en lo generado y su corrección se registran en [README-for-IAs/ESTADO.md](README-for-IAs/ESTADO.md).

### Referencias

- Firebase. (s. f.). *FCM server environment*. https://firebase.google.com/docs/cloud-messaging/server-environment
- Firebase. (s. f.). *Control access with custom claims and security rules*. https://firebase.google.com/docs/auth/admin/custom-claims
- Flutter. (s. f.). *Accessibility*. https://docs.flutter.dev/ui/accessibility
- Baseflow. (s. f.). *permission_handler*. https://pub.dev/packages/permission_handler

---
---

# PRACTICE 07
### Avisos ESCOM (ESCOM Notices)

#### Moreno Noguerón Ximena
#### 2024630201
#### 7CV4 - Native Mobile App Development
#### Professor Gabriel Hurtado Avilés
#### Due date: December 3, 2026

---

## Building an app that consumes cloud services

> Flutter app for Android and iOS that continues the role-based user system from Practice 2: Firebase authentication, Firestore profiles, an administrator role assigned from a trusted backend, and FCM push notices sent from an admin panel.

## Goal

Extend an app with authentication, profiles, user and administrator authorization, cloud data and push notifications, keeping its existing features and separating reused code from new code.

---

## Requirements

> Installing the Android Studio IDE, which we use to build mobile apps, has some hardware requirements.

### Hardware (minimum requirements)
- 64-bit Windows 10.
- 8 GB of RAM.
- 8 GB of free disk space without the emulator, 16 GB with it.

### IDE and version control
- Android Studio
- Git

### Additional tools
- Java Development Kit (JDK)
- Maven
- GitHub
- Flutter
- Node.js
- Docker

<small>Learn more: [Install Android Studio](https://developer.android.com/studio/install)</small>

---

## Technology and versions

| Tool | Version |
|---|---|
| Flutter / Dart | 3.47.2 / 3.13.2 |
| Android | minSdk 24 (Android 7.0), compile/target 36, AGP 9.1.0, Kotlin 2.4.0, Gradle 9.3.1, JDK 17 |
| iOS | Deployment target 15.0, Swift Package Manager |
| Firebase CLI / FlutterFire CLI | 15.37.0 / 1.5.0 |
| Node.js / Docker | 24.18.0 / 29.7.2 |

| Package | Version | Purpose |
|---|---|---|
| `permission_handler` | 12.0.3 (android 13.0.1, apple 9.6.5) | Notification permission status and request |
| `shared_preferences` | 2.5.6 | Theme and mode saved on the device |
| `flutter_localizations` | SDK | Material widget texts in Spanish |

Firebase packages are added in steps 2–8 and listed here.

---

### Running the app

**Android:** Flutter 3.47.2, Android Studio with SDK 36 and a phone running Android 7.0 or later.

```bash
cd Practica07/app
flutter pub get
flutter run
```

**iOS:** requires macOS with Xcode and an iPhone or simulator running iOS 15 or later.

```bash
cd Practica07/app
flutter pub get
flutter run -d <iphone-or-simulator-id>
```

**Tests:**

```bash
cd Practica07/app
flutter analyze
flutter test
```

---

## Structure

    Practica07/
    ├── README.md              <- this file (ES/EN)
    ├── README-for-IAs/        <- architecture, decisions, status and limitations
    ├── docs/                  <- permissions, test matrix, Scrum, screenshots
    └── app/                   <- Flutter app (Android + iOS)
        └── lib/
            ├── main.dart
            ├── app/           <- MaterialApp, themes and settings
            ├── permisos/      <- notification permission
            ├── pantallas/     <- home and settings screens
            └── widgets/

---

## Development

### Themes and accessibility

- **IPN Maroon** (`#6C1D45`) and **ESCOM Blue** (`#005A9C`), reused from Practice 4, built with `ColorScheme.fromSeed` using the *fidelity* variant to keep the institutional color.
- **System, light or dark** mode, chosen in *Ajustes* (Settings) and saved on the device.
- **High-contrast** variant when the system asks for it (ratio ≥ 7:1, checked in `test/tema_test.dart`).
- 48 dp touch targets, screen-reader labels and text that follows the system font size. Flutter's accessibility guidelines are checked in `test/widget_test.dart`.

### Permissions

| Platform | Permission | When it is requested |
|---|---|---|
| Android | `INTERNET` | Not requested (normal permission) |
| Android 13+ | `POST_NOTIFICATIONS` | When the user taps "Activar notificaciones" (Turn on notifications), after an explanation |
| iOS | Notifications (`UNUserNotificationCenter`) | Same as on Android |
| iOS | `UIBackgroundModes`: `remote-notification`, `fetch` | Declared in `Info.plist` |

The app handles cancellation, denial, permanent blocking, revocation from Settings and unavailable resources without crashing. Details and how to test each case are in [docs/PERMISOS.md](docs/PERMISOS.md) (Spanish).

### Reused and new

| Source | What is reused | How it works in Practice 7 |
|---|---|---|
| Practice 2 | User system: sign-up, login, profile, admin/user roles, admin CRUD | Same features with Firebase Auth, Firestore and custom claims |
| Practice 2 / 5 | Dockerized Flask backend | Trusted backend with the Admin SDK for roles and sending notices |
| Practice 4 | Maroon/Blue themes and saved settings | `lib/app/tema.dart` and `lib/app/ajustes.dart` |
| New | Push notifications, send panel, history, security rules, permissions | HU-04 to HU-10 (Sprints 2–4) |

### Tests

Test matrix in [docs/MATRIZ_PRUEBAS.md](docs/MATRIZ_PRUEBAS.md).

### Project management

- **Backlog:** [GitHub Project "Práctica 07 · Avisos ESCOM"](https://github.com/users/xime-ngrn/projects/1) with user stories (issues #2–#16), acceptance criteria, priority, relative estimate, status and iteration. Each sprint is recorded in [docs/SCRUM.md](docs/SCRUM.md) (Spanish).
- **One-day sprints** from November 30 to December 3 to meet the due date. Sprint 1 (Nov 27–29) covered the initial setup.
- **Workflow:** one branch per purpose (`chore/…`, `feat/…`, `test/…`, `docs/…`) → PR with an English title and description (problem, change, how to test, visual evidence and linked issue) → CI → review by another person → merge.
- **`main` protection:** a ruleset requires a PR, one approval (dismissed when new commits arrive) and the "Flutter analyze + test" check; deleting the branch and force pushes are blocked. Authors cannot approve their own PRs.
- **CI:** [Practica07 CI](../.github/workflows/practica07.yml) runs `flutter analyze` and `flutter test` on every PR that touches `Practica07/`, without private credentials.

### Use of AI tools

| Tool | Assisted tasks | How it was verified |
|---|---|---|
| Claude Code (Claude Opus 5.5) | Environment setup, theme and permission code, automated tests, drafts of the documentation and the plan; GitHub Projects backlog and `main` protection with `gh` | `flutter analyze`, `flutter test` (22 tests), review of the Project and the ruleset on GitHub |

Errors found in the generated output and how they were fixed are logged in [README-for-IAs/ESTADO.md](README-for-IAs/ESTADO.md).

### References

- Firebase. (n.d.). *FCM server environment*. https://firebase.google.com/docs/cloud-messaging/server-environment
- Firebase. (n.d.). *Control access with custom claims and security rules*. https://firebase.google.com/docs/auth/admin/custom-claims
- Flutter. (n.d.). *Accessibility*. https://docs.flutter.dev/ui/accessibility
- Baseflow. (n.d.). *permission_handler*. https://pub.dev/packages/permission_handler
