import 'package:avisos_escom/permisos/permiso_notificaciones.dart';
import 'package:permission_handler/permission_handler.dart';

/// Doble de prueba del sistema operativo: devuelve lo que se le indique.
class FuentePermisoFalsa implements FuentePermiso {
  FuentePermisoFalsa({
    this.actual = PermissionStatus.denied,
    this.respuesta = PermissionStatus.granted,
    this.solicitado = false,
  });

  /// Lo que devuelve `estado()`.
  PermissionStatus actual;

  /// Lo que "elige" el usuario en el diálogo del sistema.
  PermissionStatus respuesta;

  bool solicitado;
  Object? fallo;
  int vecesSolicitado = 0;
  int vecesAjustes = 0;

  @override
  Future<PermissionStatus> estado() async {
    if (fallo != null) throw fallo!;
    return actual;
  }

  @override
  Future<PermissionStatus> solicitar() async {
    if (fallo != null) throw fallo!;
    vecesSolicitado++;
    actual = respuesta;
    return respuesta;
  }

  @override
  Future<bool> abrirAjustes() async {
    vecesAjustes++;
    return true;
  }

  @override
  Future<bool> yaSeSolicito() async => solicitado;

  @override
  Future<void> marcarSolicitado() async => solicitado = true;
}
