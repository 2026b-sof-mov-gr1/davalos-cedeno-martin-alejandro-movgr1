import 'package:flutter/material.dart';

/// Modelo de datos para representar cada escenario de calificación de recursos
class Scenario {
  final String text;
  final Color textColor;
  final Color backgroundColor;
  final bool isLandscape;

  const Scenario({
    required this.text,
    required this.textColor,
    required this.backgroundColor,
    required this.isLandscape,
  });
}
