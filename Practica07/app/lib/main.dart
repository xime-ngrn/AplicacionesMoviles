import 'package:flutter/material.dart';

import 'app/ajustes.dart';
import 'app/app.dart';
import 'permisos/permiso_notificaciones.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final ajustes = Ajustes();
  await ajustes.cargar();

  final permisoNotificaciones = ControladorPermiso(
    FuentePermisoNotificaciones(),
  );

  runApp(AppAvisos(
    ajustes: ajustes,
    permisoNotificaciones: permisoNotificaciones,
  ));
}
