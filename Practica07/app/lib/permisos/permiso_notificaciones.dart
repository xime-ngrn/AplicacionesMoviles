import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Estados que la interfaz sabe mostrar. Traducen los de `permission_handler`
/// a lo que el usuario puede hacer en cada caso.
enum EstadoPermiso {
  /// Aún no se consulta al sistema.
  desconocido,

  /// Nunca se ha pedido: se puede mostrar la explicación y solicitar.
  sinSolicitar,

  /// El usuario lo concedió.
  concedido,

  /// iOS: entrega silenciosa (aparece en el Centro de notificaciones).
  provisional,

  /// Lo rechazó o canceló el diálogo. Se puede volver a pedir o ir a Ajustes.
  denegado,

  /// Bloqueado (rechazo permanente o restricción): sólo desde Ajustes.
  bloqueado,

  /// La plataforma no lo admite o el plugin falló.
  noDisponible;

  bool get permiteAvisos => this == concedido || this == provisional;
}

/// Acceso al sistema operativo. Es una interfaz para poder probar el
/// controlador con un doble de prueba, sin teléfono.
abstract class FuentePermiso {
  Future<PermissionStatus> estado();
  Future<PermissionStatus> solicitar();
  Future<bool> abrirAjustes();
  Future<bool> yaSeSolicito();
  Future<void> marcarSolicitado();
}

/// Implementación real para el permiso de notificaciones
/// (POST_NOTIFICATIONS en Android 13+, UNUserNotificationCenter en iOS).
class FuentePermisoNotificaciones implements FuentePermiso {
  FuentePermisoNotificaciones({SharedPreferencesAsync? prefs})
      : _prefs = prefs ?? SharedPreferencesAsync();

  static const _clave = 'permiso_notificaciones_solicitado';
  final SharedPreferencesAsync _prefs;

  @override
  Future<PermissionStatus> estado() => Permission.notification.status;

  @override
  Future<PermissionStatus> solicitar() => Permission.notification.request();

  @override
  Future<bool> abrirAjustes() => openAppSettings();

  @override
  Future<bool> yaSeSolicito() async => await _prefs.getBool(_clave) ?? false;

  @override
  Future<void> marcarSolicitado() => _prefs.setBool(_clave, true);
}

/// Estado del permiso para la interfaz. Nunca lanza excepciones: cualquier
/// falla se convierte en [EstadoPermiso.noDisponible] con un mensaje.
class ControladorPermiso extends ChangeNotifier {
  ControladorPermiso(this._fuente);

  final FuentePermiso _fuente;

  EstadoPermiso _estado = EstadoPermiso.desconocido;
  EstadoPermiso get estado => _estado;

  String? _error;
  String? get error => _error;

  /// `true` si el permiso estaba concedido y se perdió fuera de la app
  /// (el usuario lo desactivó en Ajustes del sistema).
  bool _revocado = false;
  bool get revocado => _revocado;

  bool _ocupado = false;
  bool get ocupado => _ocupado;

  /// Consulta el estado sin mostrar diálogos. Se llama al abrir la pantalla
  /// y cada vez que la app vuelve a primer plano.
  Future<void> actualizar() async {
    final antes = _estado;
    final nuevo = await _consultar(_fuente.estado);
    _revocado = antes.permiteAvisos && !nuevo.permiteAvisos;
    _estado = nuevo;
    notifyListeners();
  }

  /// Muestra el diálogo del sistema. Se llama sólo cuando el usuario pide
  /// una función que necesita el permiso.
  Future<EstadoPermiso> solicitar() async {
    if (_ocupado) return _estado; // evita pedirlo dos veces por doble toque
    _ocupado = true;
    notifyListeners();
    try {
      _estado = await _consultar(_fuente.solicitar, despuesDePedir: true);
      _revocado = false;
      try {
        await _fuente.marcarSolicitado();
      } catch (e) {
        debugPrint('No se pudo recordar la solicitud: $e');
      }
    } finally {
      _ocupado = false;
      notifyListeners();
    }
    return _estado;
  }

  Future<bool> abrirAjustes() async {
    try {
      return await _fuente.abrirAjustes();
    } catch (e) {
      _error = 'No se pudieron abrir los ajustes del sistema.';
      notifyListeners();
      return false;
    }
  }

  Future<EstadoPermiso> _consultar(
    Future<PermissionStatus> Function() accion, {
    bool despuesDePedir = false,
  }) async {
    try {
      final status = await accion();
      final solicitado = despuesDePedir || await _fuente.yaSeSolicito();
      _error = null;
      return traducir(status, solicitado: solicitado);
    } on MissingPluginException {
      _error = 'Esta plataforma no admite notificaciones.';
      return EstadoPermiso.noDisponible;
    } catch (e) {
      _error = 'No se pudo consultar el permiso ($e).';
      return EstadoPermiso.noDisponible;
    }
  }

  @visibleForTesting
  static EstadoPermiso traducir(
    PermissionStatus status, {
    required bool solicitado,
  }) {
    return switch (status) {
      PermissionStatus.granted ||
      PermissionStatus.limited =>
        EstadoPermiso.concedido,
      PermissionStatus.provisional => EstadoPermiso.provisional,
      PermissionStatus.permanentlyDenied ||
      PermissionStatus.restricted =>
        EstadoPermiso.bloqueado,
      PermissionStatus.denied =>
        solicitado ? EstadoPermiso.denegado : EstadoPermiso.sinSolicitar,
    };
  }
}
