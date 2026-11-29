# Limitaciones

## iOS

- Compilar y ejecutar en iOS requiere **macOS con Xcode**. Plan: Mac de un compañero; se documentará cuál se usó y qué se verificó.
- Recibir push reales en iOS requiere la capacidad **Push Notifications** y una **llave APNs** subida a Firebase. Ambas necesitan una cuenta del **Apple Developer Program** (de pago). Con un *Personal Team* gratuito no se puede habilitar esa capacidad.
- Si no hay cuenta de pago: se demuestran en iOS autenticación, perfil, roles, permisos, bandeja e historial, y se documenta que la entrega FCM → APNs no se pudo verificar.
- Una notificación local o `xcrun simctl push` **no** demuestra FCM; sólo sirve para probar la apertura desde una notificación.

## Entrega de notificaciones

- FCM no garantiza entrega inmediata: depende de la red, del ahorro de batería (Doze en Android) y de la prioridad del mensaje.
- Android: si el usuario **fuerza la detención** de la app, no recibe mensajes hasta que la vuelva a abrir.
- iOS: si el usuario cierra la app deslizándola, los mensajes sólo de datos no se entregan; los que traen `notification` sí se muestran.
- "Aceptado por FCM" sólo significa que FCM recibió el mensaje, no que el usuario lo vio ni lo leyó.

## Permisos

- En Android, consultar el permiso no indica si el rechazo es permanente; sólo se sabe al pedirlo. Por eso el estado "rechazado" ofrece reintentar y abrir Ajustes.
- En Android, revocar un permiso desde Ajustes **reinicia el proceso** de la app; al volver se consulta de nuevo.
- En Android 12 o menor no existe el diálogo de notificaciones; si el usuario las apagó, sólo se activan desde Ajustes.

## Servicios y cuotas

- Plan **Spark** (gratis): Firestore con 50 000 lecturas y 20 000 escrituras diarias; FCM sin costo.
- No se usa Cloud Functions porque requiere el plan Blaze.
- El backend corre en la PC con Docker; para que el teléfono lo alcance hace falta la misma red o un túnel (`cloudflared`), así que no está disponible 24/7.

## Entorno

- Los emuladores de Firebase requieren **JDK 21**.
- La ruta del Android SDK tiene espacios; `flutter doctor` lo marca como advertencia.
