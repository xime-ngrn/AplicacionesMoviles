import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'tema.dart';

/// Preferencias de apariencia guardadas en el dispositivo.
///
/// Son locales a propósito: no son datos de la cuenta, así que no van a
/// Firestore ni se mezclan entre usuarios.
class Ajustes extends ChangeNotifier {
  Ajustes({SharedPreferencesAsync? prefs})
      : _prefs = prefs ?? SharedPreferencesAsync();

  static const _claveTema = 'tema';
  static const _claveModo = 'modo_tema';
  final SharedPreferencesAsync _prefs;

  TemaApp _tema = TemaApp.guinda;
  TemaApp get tema => _tema;

  ThemeMode _modo = ThemeMode.system;
  ThemeMode get modo => _modo;

  Future<void> cargar() async {
    try {
      final tema = await _prefs.getString(_claveTema);
      final modo = await _prefs.getString(_claveModo);
      _tema = TemaApp.values.firstWhere(
        (t) => t.name == tema,
        orElse: () => TemaApp.guinda,
      );
      _modo = ThemeMode.values.firstWhere(
        (m) => m.name == modo,
        orElse: () => ThemeMode.system,
      );
    } catch (e) {
      debugPrint('No se pudieron cargar los ajustes: $e');
    }
  }

  Future<void> cambiarTema(TemaApp nuevo) async {
    if (nuevo == _tema) return;
    _tema = nuevo;
    notifyListeners();
    await _guardar(_claveTema, nuevo.name);
  }

  Future<void> cambiarModo(ThemeMode nuevo) async {
    if (nuevo == _modo) return;
    _modo = nuevo;
    notifyListeners();
    await _guardar(_claveModo, nuevo.name);
  }

  Future<void> _guardar(String clave, String valor) async {
    try {
      await _prefs.setString(clave, valor);
    } catch (e) {
      debugPrint('No se pudo guardar "$clave": $e');
    }
  }
}
