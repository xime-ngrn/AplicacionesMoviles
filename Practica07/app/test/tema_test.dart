import 'package:avisos_escom/app/tema.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Relación de contraste WCAG 2.x entre dos colores.
double contraste(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final (claro, oscuro) = la > lb ? (la, lb) : (lb, la);
  return (claro + 0.05) / (oscuro + 0.05);
}

void main() {
  for (final tema in TemaApp.values) {
    for (final altoContraste in [false, true]) {
      final variantes = {
        'claro': TemasApp.claro(tema, altoContraste: altoContraste),
        'oscuro': TemasApp.oscuro(tema, altoContraste: altoContraste),
      };
      final minimo = altoContraste ? 7.0 : 4.5; // WCAG AAA / AA

      variantes.forEach((nombre, datos) {
        final c = datos.colorScheme;
        final barra = datos.appBarTheme;
        final sufijo = altoContraste ? ' (alto contraste)' : '';

        test('${tema.etiqueta} $nombre$sufijo cumple contraste $minimo:1', () {
          expect(contraste(c.primary, c.onPrimary), greaterThanOrEqualTo(minimo));
          expect(contraste(c.surface, c.onSurface), greaterThanOrEqualTo(minimo));
          expect(contraste(c.error, c.onError), greaterThanOrEqualTo(4.5));
          expect(
            contraste(barra.backgroundColor!, barra.foregroundColor!),
            greaterThanOrEqualTo(4.5),
          );
        });
      });
    }
  }

  test('el tema claro conserva el color institucional como primario', () {
    for (final tema in TemaApp.values) {
      final primario = TemasApp.claro(tema).colorScheme.primary;
      // fidelity: el primario debe parecerse a la semilla (mismo matiz).
      final h1 = HSLColor.fromColor(primario).hue;
      final h2 = HSLColor.fromColor(tema.semilla).hue;
      expect((h1 - h2).abs(), lessThan(15), reason: tema.etiqueta);
    }
  });

  test('las áreas táctiles son de al menos 48 dp', () {
    final datos = TemasApp.claro(TemaApp.guinda);
    expect(datos.materialTapTargetSize, MaterialTapTargetSize.padded);
  });
}
