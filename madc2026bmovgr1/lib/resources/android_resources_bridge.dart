import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/scenario.dart';

/// Servicio puente que conecta Dart con las carpetas res/ de Android mediante MethodChannel
class AndroidResourcesBridge {
  static const MethodChannel _channel = MethodChannel('com.example.recursos/android');

  /// Consulta directamente a las carpetas XML de Android:
  /// - res/values/
  /// - res/values-land/
  /// - res/values-en/
  /// - res/values-en-land/
  static Future<Scenario> fetchFromAndroidRes({
    required bool isLandscape,
    required bool isEnglish,
  }) async {
    try {
      final Map<dynamic, dynamic>? data = await _channel.invokeMethod(
        'obtenerRecursoNativo',
        {
          'isLandscape': isLandscape,
          'isEnglish': isEnglish,
        },
      );

      if (data != null) {
        return Scenario(
          text: data['text'] as String,
          textColor: Color(data['textColor'] as int),
          backgroundColor: Color(data['backgroundColor'] as int),
          isLandscape: isLandscape,
        );
      }
    } on PlatformException catch (e) {
      debugPrint('Error leyendo recursos de Android nativo: ${e.message}');
    }

    // Fallback por seguridad si se ejecuta fuera de Android (Paleta 7-Eleven)
    return const Scenario(
      text: 'Bienvenido querido usuario :)',
      textColor: Color(0xFFFFFFFF),
      backgroundColor: Color(0xFF008060),
      isLandscape: false,
    );
  }
}
