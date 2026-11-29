import 'package:flutter/material.dart';

import '../permisos/permiso_notificaciones.dart';

/// Muestra el estado del permiso de notificaciones y la acción que
/// corresponde. Cubre cancelación, rechazo, bloqueo y recurso no disponible;
/// en ningún caso se pierde el acceso al resto de la app.
class TarjetaPermisoNotificaciones extends StatelessWidget {
  const TarjetaPermisoNotificaciones({super.key, required this.permiso});

  final ControladorPermiso permiso;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: permiso,
      builder: (context, _) {
        final esquema = Theme.of(context).colorScheme;
        final (icono, titulo, detalle) = _textos(permiso.estado);
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icono, color: esquema.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          titulo,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // liveRegion: el lector de pantalla anuncia los cambios.
                Semantics(liveRegion: true, child: Text(detalle)),
                if (permiso.error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    permiso.error!,
                    style: TextStyle(color: esquema.error),
                  ),
                ],
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _acciones(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  (IconData, String, String) _textos(EstadoPermiso estado) {
    return switch (estado) {
      EstadoPermiso.desconocido => (
          Icons.hourglass_empty,
          'Notificaciones',
          'Consultando el permiso…',
        ),
      EstadoPermiso.sinSolicitar => (
          Icons.notifications_none,
          'Notificaciones desactivadas',
          'Actívalas para recibir los avisos del administrador. '
              'Si prefieres no hacerlo, el historial seguirá dentro de la app.',
        ),
      EstadoPermiso.concedido => (
          Icons.notifications_active,
          'Notificaciones activadas',
          'Recibirás los avisos aunque la app esté en segundo plano.',
        ),
      EstadoPermiso.provisional => (
          Icons.notifications_paused,
          'Entrega silenciosa',
          'Los avisos llegan sin sonido al Centro de notificaciones. '
              'Puedes cambiarlo en Ajustes.',
        ),
      EstadoPermiso.denegado => (
          Icons.notifications_off,
          'Permiso rechazado',
          'No recibirás avisos fuera de la app, pero puedes consultarlos '
              'en el historial. Puedes intentarlo de nuevo o abrir Ajustes.',
        ),
      EstadoPermiso.bloqueado => (
          Icons.block,
          'Notificaciones bloqueadas',
          'El sistema ya no muestra el diálogo. Actívalas desde Ajustes; '
              'mientras tanto, el historial sigue disponible.',
        ),
      EstadoPermiso.noDisponible => (
          Icons.error_outline,
          'Notificaciones no disponibles',
          'Este dispositivo no permite notificaciones en este momento. '
              'El resto de la app funciona con normalidad.',
        ),
    };
  }

  List<Widget> _acciones(BuildContext context) {
    final abrirAjustes = OutlinedButton.icon(
      onPressed: permiso.abrirAjustes,
      icon: const Icon(Icons.settings_outlined),
      label: const Text('Abrir ajustes'),
    );
    return switch (permiso.estado) {
      EstadoPermiso.sinSolicitar => [
          FilledButton.icon(
            onPressed: permiso.ocupado ? null : () => _pedir(context),
            icon: const Icon(Icons.notifications_outlined),
            label: const Text('Activar notificaciones'),
          ),
        ],
      EstadoPermiso.denegado => [
          FilledButton(
            onPressed: permiso.ocupado ? null : () => _pedir(context),
            child: const Text('Intentar de nuevo'),
          ),
          abrirAjustes,
        ],
      EstadoPermiso.provisional || EstadoPermiso.bloqueado => [abrirAjustes],
      EstadoPermiso.noDisponible => [
          OutlinedButton(
            onPressed: permiso.actualizar,
            child: const Text('Reintentar'),
          ),
        ],
      EstadoPermiso.desconocido || EstadoPermiso.concedido => const [],
    };
  }

  /// Explica para qué sirve el permiso antes del diálogo del sistema.
  /// "Ahora no" es una cancelación: no se pide nada y la app sigue igual.
  Future<void> _pedir(BuildContext context) async {
    final mensajero = ScaffoldMessenger.of(context);
    final continuar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.notifications_outlined),
        title: const Text('¿Activar notificaciones?'),
        content: const Text(
          'Las usamos sólo para los avisos que envía el administrador. '
          'No incluyen datos personales y siempre podrás verlos en el '
          'historial de la app.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Ahora no'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Continuar'),
          ),
        ],
      ),
    );
    if (continuar != true) {
      mensajero.showSnackBar(
        const SnackBar(content: Text('Puedes activarlas cuando quieras.')),
      );
      return;
    }
    final estado = await permiso.solicitar();
    if (estado == EstadoPermiso.denegado || estado == EstadoPermiso.bloqueado) {
      mensajero.showSnackBar(
        const SnackBar(
          content: Text('Sin notificaciones: los avisos quedarán en el historial.'),
        ),
      );
    }
  }
}
