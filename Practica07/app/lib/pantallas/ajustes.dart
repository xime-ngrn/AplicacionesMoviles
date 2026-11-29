import 'package:flutter/material.dart';

import '../app/ajustes.dart';
import '../app/tema.dart';

/// Apariencia: tema institucional y modo claro/oscuro/sistema.
class PantallaAjustes extends StatelessWidget {
  const PantallaAjustes({super.key, required this.ajustes});

  final Ajustes ajustes;

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: ajustes,
          builder: (context, _) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Semantics(
                header: true,
                child: Text('Tema institucional', style: texto.titleMedium),
              ),
              const SizedBox(height: 8),
              SegmentedButton<TemaApp>(
                showSelectedIcon: false,
                segments: [
                  for (final tema in TemaApp.values)
                    ButtonSegment(
                      value: tema,
                      label: Text(tema.etiqueta),
                      icon: Icon(Icons.circle, color: tema.semilla),
                    ),
                ],
                selected: {ajustes.tema},
                onSelectionChanged: (s) => ajustes.cambiarTema(s.first),
              ),
              const SizedBox(height: 24),
              Semantics(
                header: true,
                child: Text('Modo', style: texto.titleMedium),
              ),
              const SizedBox(height: 8),
              SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text('Sistema'),
                    icon: Icon(Icons.brightness_auto_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text('Claro'),
                    icon: Icon(Icons.light_mode_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text('Oscuro'),
                    icon: Icon(Icons.dark_mode_outlined),
                  ),
                ],
                selected: {ajustes.modo},
                onSelectionChanged: (s) => ajustes.cambiarModo(s.first),
              ),
              const SizedBox(height: 24),
              Text(
                'Si activas "Aumentar contraste" en tu teléfono, la app usa '
                'una variante de alto contraste del tema elegido. El tamaño '
                'del texto sigue la configuración del sistema.',
                style: texto.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
