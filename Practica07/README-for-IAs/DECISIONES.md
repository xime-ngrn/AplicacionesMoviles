# Decisiones

| # | Decisión | Alternativas | Motivo |
|---|---|---|---|
| D-01 | **Flutter** con Dart | KMP + Compose Multiplatform | Misma tecnología de las prácticas 4 y 5; una sola UI para Android e iOS; plugins oficiales de FlutterFire |
| D-02 | **Continuar la Práctica 2** (usuarios con roles) | Continuar la P5 / app nueva | La P2 ya define registro, login, perfil, roles y CRUD del admin, que es lo que pide el Ejercicio 1. De la P5 no hay cliente Flutter terminado; su backend es el mismo de la P2 |
| D-03 | **Backend Flask dockerizado** + `firebase-admin` | Cloud Functions | Cloud Functions requiere el plan Blaze (de pago); el PDF permite el backend dockerizado. Auth, Firestore y FCM funcionan en el plan Spark |
| D-04 | **Firestore** | Realtime Database | Reglas con validación por campo, consultas por subcolección y caché offline activa por defecto en móviles |
| D-05 | Rol por **custom claim** `admin: true` | Campo `rol` editable en Firestore | El claim sólo lo cambia el Admin SDK y llega firmado en el token; las reglas lo leen en `request.auth.token.admin` |
| D-06 | Configuración cliente de Firebase **fuera del repo** + archivo de ejemplo | Subirla | Aunque no es un secreto de servidor, se evita que el repo público quede ligado al proyecto y se cumple "configuración de ejemplo sin secretos". CI usa el ejemplo |
| D-07 | Temas de la P4 con `ColorScheme.fromSeed(fidelity)` + variante de alto contraste | Paleta manual | Conserva el color institucional y genera combinaciones accesibles para claro/oscuro; se prueba el contraste |
| D-08 | `permission_handler` para el permiso de notificaciones | `firebase_messaging.requestPermission` | Distingue denegado / bloqueado / restringido / provisional y abre Ajustes; funciona antes de configurar Firebase. Con Swift Package Manager habilita `PERMISSION_NOTIFICATIONS` sin editar un Podfile. Se fija en **12.0.3**: la 13.x trae `permission_handler_android` 14.x, que exige `compileSdk` 37, y Flutter 3.47.2 sólo soporta hasta AGP 9.2 (máximo SDK 36) |
| D-09 | Pedir el permiso **en contexto**, con explicación previa | Pedirlo al iniciar la app | Lo exige el PDF ("al necesitar una función") y evita rechazos por sorpresa |
| D-10 | `ChangeNotifier` + `ListenableBuilder` | Provider, Riverpod, Bloc | Sin dependencias extra y el mismo patrón de la P4 |
| D-11 | App en **español (es-MX)** con `flutter_localizations` | Sólo inglés | Usuarios del grupo; README en ES/EN y PR en inglés como pide el PDF |
| D-12 | Repositorio **AplicacionesMoviles** (público) con carpeta `Practica07/` y CI filtrado por ruta | Repo nuevo | Mantiene el historial de las prácticas anteriores y la liga ya conocida |
| D-13 | Paquete `mx.ipn.escom.avisos_escom` (Android) / `mx.ipn.escom.avisosEscom` (iOS) | `com.example…` | Los ID quedan registrados en Firebase; `com.example` no debe usarse |
| D-14 | **Ruleset en `main`**: PR, 1 aprobación, check de CI, sin borrado ni *force push* y sin excepciones | Push directo a `main` | El PDF pide que cada entrega entre por PR, con revisión de otra persona y CI en verde; el autor no aprueba su propio PR |
| D-15 | **Sprints de un día** del 30 nov al 3 dic | Un Sprint de una semana | La entrega es el 3 de diciembre; un objetivo diario permite revisar el incremento y ajustar cada día |
