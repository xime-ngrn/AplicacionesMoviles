import 'package:flutter/material.dart';

/// Temas institucionales que pide la práctica (reutilizados de la Práctica 4).
enum TemaApp {
  guinda('Guinda IPN', Color(0xFF6C1D45)),
  azul('Azul ESCOM', Color(0xFF005A9C));

  const TemaApp(this.etiqueta, this.semilla);
  final String etiqueta;
  final Color semilla;
}

/// Construye los [ThemeData] claro/oscuro de cada tema, más una variante de
/// alto contraste que Flutter aplica cuando el sistema la solicita.
class TemasApp {
  static ThemeData claro(TemaApp tema, {bool altoContraste = false}) =>
      _construir(tema, Brightness.light, altoContraste);

  static ThemeData oscuro(TemaApp tema, {bool altoContraste = false}) =>
      _construir(tema, Brightness.dark, altoContraste);

  static ThemeData _construir(
    TemaApp tema,
    Brightness brillo,
    bool altoContraste,
  ) {
    final esquema = ColorScheme.fromSeed(
      seedColor: tema.semilla,
      brightness: brillo,
      // fidelity conserva el tono institucional como color primario.
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
      contrastLevel: altoContraste ? 1.0 : 0.0,
    );
    final esClaro = brillo == Brightness.light;

    return ThemeData(
      colorScheme: esquema,
      // Controles accesibles: áreas táctiles de al menos 48x48 dp.
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        backgroundColor:
            esClaro ? esquema.primary : esquema.primaryContainer,
        foregroundColor:
            esClaro ? esquema.onPrimary : esquema.onPrimaryContainer,
      ),
      cardTheme: const CardThemeData(
        margin: EdgeInsets.symmetric(vertical: 8),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
