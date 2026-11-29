import 'package:avisos_escom/permisos/permiso_notificaciones.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:permission_handler/permission_handler.dart';

import 'dobles/fuente_permiso_falsa.dart';

void main() {
  group('traducir', () {
    test('cada estado del sistema tiene un estado de la interfaz', () {
      EstadoPermiso t(PermissionStatus s, {bool solicitado = false}) =>
          ControladorPermiso.traducir(s, solicitado: solicitado);

      expect(t(PermissionStatus.granted), EstadoPermiso.concedido);
      expect(t(PermissionStatus.limited), EstadoPermiso.concedido);
      expect(t(PermissionStatus.provisional), EstadoPermiso.provisional);
      expect(t(PermissionStatus.permanentlyDenied), EstadoPermiso.bloqueado);
      expect(t(PermissionStatus.restricted), EstadoPermiso.bloqueado);
      expect(t(PermissionStatus.denied), EstadoPermiso.sinSolicitar);
      expect(
        t(PermissionStatus.denied, solicitado: true),
        EstadoPermiso.denegado,
      );
    });
  });

  group('ControladorPermiso', () {
    test('consultar no abre el diálogo del sistema', () async {
      final fuente = FuentePermisoFalsa();
      final permiso = ControladorPermiso(fuente);

      await permiso.actualizar();

      expect(permiso.estado, EstadoPermiso.sinSolicitar);
      expect(fuente.vecesSolicitado, 0);
    });

    test('conceder el permiso', () async {
      final fuente = FuentePermisoFalsa(respuesta: PermissionStatus.granted);
      final permiso = ControladorPermiso(fuente);

      expect(await permiso.solicitar(), EstadoPermiso.concedido);
      expect(fuente.solicitado, isTrue);
    });

    test('rechazar o cancelar el diálogo deja reintentar', () async {
      final fuente = FuentePermisoFalsa(respuesta: PermissionStatus.denied);
      final permiso = ControladorPermiso(fuente);

      expect(await permiso.solicitar(), EstadoPermiso.denegado);

      // Al volver a abrir la app recuerda que ya se pidió.
      final otraSesion = ControladorPermiso(fuente);
      await otraSesion.actualizar();
      expect(otraSesion.estado, EstadoPermiso.denegado);
    });

    test('rechazo permanente queda bloqueado', () async {
      final fuente = FuentePermisoFalsa(
        respuesta: PermissionStatus.permanentlyDenied,
      );
      final permiso = ControladorPermiso(fuente);

      expect(await permiso.solicitar(), EstadoPermiso.bloqueado);
      expect(await permiso.abrirAjustes(), isTrue);
      expect(fuente.vecesAjustes, 1);
    });

    test('detecta la revocación desde Ajustes', () async {
      final fuente = FuentePermisoFalsa(
        actual: PermissionStatus.granted,
        solicitado: true,
      );
      final permiso = ControladorPermiso(fuente);
      await permiso.actualizar();
      expect(permiso.estado, EstadoPermiso.concedido);
      expect(permiso.revocado, isFalse);

      fuente.actual = PermissionStatus.denied; // el usuario lo quitó
      await permiso.actualizar();

      expect(permiso.estado, EstadoPermiso.denegado);
      expect(permiso.revocado, isTrue);

      await permiso.actualizar();
      expect(permiso.revocado, isFalse, reason: 'sólo se avisa una vez');
    });

    test('un plugin ausente no cierra la app', () async {
      final fuente = FuentePermisoFalsa()
        ..fallo = MissingPluginException('sin implementación');
      final permiso = ControladorPermiso(fuente);

      await permiso.actualizar();
      expect(permiso.estado, EstadoPermiso.noDisponible);
      expect(permiso.error, isNotNull);

      expect(await permiso.solicitar(), EstadoPermiso.noDisponible);
    });

    test('un error del sistema se recupera al reintentar', () async {
      final fuente = FuentePermisoFalsa()..fallo = PlatformException(code: 'x');
      final permiso = ControladorPermiso(fuente);

      await permiso.actualizar();
      expect(permiso.estado, EstadoPermiso.noDisponible);

      fuente.fallo = null;
      await permiso.actualizar();
      expect(permiso.estado, EstadoPermiso.sinSolicitar);
      expect(permiso.error, isNull);
    });
  });
}
