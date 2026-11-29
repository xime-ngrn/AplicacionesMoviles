import 'package:flutter/material.dart';

import '../app/ajustes.dart';
import '../permisos/permiso_notificaciones.dart';
import '../widgets/tarjeta_permiso_notificaciones.dart';
import 'ajustes.dart';

/// Pantalla provisional del Paso 0. En los siguientes pasos se reemplaza por
/// el flujo de sesión (login → perfil / panel del administrador).
class PantallaInicio extends StatefulWidget {
  const PantallaInicio({
    super.key,
    required this.ajustes,
    required this.permisoNotificaciones,
  });

  final Ajustes ajustes;
  final ControladorPermiso permisoNotificaciones;

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Sólo consulta; el diálogo aparece cuando el usuario lo pide.
    widget.permisoNotificaciones.actualizar();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Al volver de Ajustes del sistema el permiso pudo cambiar (revocación).
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _revisarPermiso();
  }

  Future<void> _revisarPermiso() async {
    final permiso = widget.permisoNotificaciones;
    await permiso.actualizar();
    if (!mounted || !permiso.revocado) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Desactivaste las notificaciones. Los avisos seguirán en el historial.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Avisos ESCOM'),
        actions: [
          IconButton(
            tooltip: 'Ajustes',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => PantallaAjustes(ajustes: widget.ajustes),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text('Práctica 7', style: texto.titleLarge),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Entorno listo: temas institucionales, modo claro/oscuro '
                      'y manejo del permiso de notificaciones. Aquí irán el '
                      'inicio de sesión, el perfil, el panel del administrador '
                      'y el historial de avisos.',
                    ),
                  ],
                ),
              ),
            ),
            TarjetaPermisoNotificaciones(
              permiso: widget.permisoNotificaciones,
            ),
          ],
        ),
      ),
    );
  }
}
