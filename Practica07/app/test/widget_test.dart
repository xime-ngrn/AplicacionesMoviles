import 'package:avisos_escom/app/ajustes.dart';
import 'package:avisos_escom/app/app.dart';
import 'package:avisos_escom/app/tema.dart';
import 'package:avisos_escom/permisos/permiso_notificaciones.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'dobles/fuente_permiso_falsa.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  Future<(Ajustes, FuentePermisoFalsa)> abrirApp(
    WidgetTester tester, {
    PermissionStatus respuesta = PermissionStatus.granted,
  }) async {
    final ajustes = Ajustes();
    await ajustes.cargar();
    final fuente = FuentePermisoFalsa(respuesta: respuesta);
    await tester.pumpWidget(AppAvisos(
      ajustes: ajustes,
      permisoNotificaciones: ControladorPermiso(fuente),
    ));
    await tester.pumpAndSettle();
    return (ajustes, fuente);
  }

  testWidgets('la pantalla inicial cumple las guías de accesibilidad',
      (tester) async {
    final semantica = tester.ensureSemantics();
    await abrirApp(tester);

    expect(find.text('Avisos ESCOM'), findsOneWidget);
    expect(find.text('Activar notificaciones'), findsOneWidget);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    semantica.dispose();
  });

  testWidgets('"Ahora no" cancela sin pedir el permiso', (tester) async {
    final (_, fuente) = await abrirApp(tester);

    await tester.tap(find.text('Activar notificaciones'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ahora no'));
    await tester.pumpAndSettle();

    expect(fuente.vecesSolicitado, 0);
    expect(find.text('Puedes activarlas cuando quieras.'), findsOneWidget);
    expect(find.text('Activar notificaciones'), findsOneWidget);
  });

  testWidgets('rechazar el permiso ofrece reintentar y abrir ajustes',
      (tester) async {
    final (_, fuente) =
        await abrirApp(tester, respuesta: PermissionStatus.denied);

    await tester.tap(find.text('Activar notificaciones'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continuar'));
    await tester.pumpAndSettle();

    expect(fuente.vecesSolicitado, 1);
    expect(find.text('Permiso rechazado'), findsOneWidget);
    expect(find.text('Intentar de nuevo'), findsOneWidget);
    expect(find.text('Abrir ajustes'), findsOneWidget);
  });

  testWidgets('cambia a Azul ESCOM en modo oscuro y lo recuerda',
      (tester) async {
    final (ajustes, _) = await abrirApp(tester);

    await tester.tap(find.byTooltip('Ajustes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Azul ESCOM'));
    await tester.tap(find.text('Oscuro'));
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    expect(
      app.darkTheme!.colorScheme.primary,
      TemasApp.oscuro(TemaApp.azul).colorScheme.primary,
    );

    final recargados = Ajustes();
    await recargados.cargar();
    expect(recargados.tema, TemaApp.azul);
    expect(recargados.modo, ThemeMode.dark);
    expect(ajustes.tema, TemaApp.azul);
  });
}
