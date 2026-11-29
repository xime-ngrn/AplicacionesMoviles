import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../pantallas/inicio.dart';
import '../permisos/permiso_notificaciones.dart';
import 'ajustes.dart';
import 'tema.dart';

class AppAvisos extends StatelessWidget {
  const AppAvisos({
    super.key,
    required this.ajustes,
    required this.permisoNotificaciones,
  });

  final Ajustes ajustes;
  final ControladorPermiso permisoNotificaciones;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ajustes,
      builder: (context, _) => MaterialApp(
        title: 'Avisos ESCOM',
        debugShowCheckedModeBanner: false,
        theme: TemasApp.claro(ajustes.tema),
        darkTheme: TemasApp.oscuro(ajustes.tema),
        highContrastTheme: TemasApp.claro(ajustes.tema, altoContraste: true),
        highContrastDarkTheme:
            TemasApp.oscuro(ajustes.tema, altoContraste: true),
        themeMode: ajustes.modo,
        locale: const Locale('es', 'MX'),
        supportedLocales: const [Locale('es', 'MX'), Locale('en')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: PantallaInicio(
          ajustes: ajustes,
          permisoNotificaciones: permisoNotificaciones,
        ),
      ),
    );
  }
}
