import 'package:flutter/material.dart';
import '../models/scenario.dart';

/// Recursos equivalentes a los calificadores de Android con la paleta 7-Eleven:
/// 1. res/values/         (Vertical - Defecto)    -> Fondo Verde (#008060) / Texto Blanco (#FFFFFF)
/// 2. res/values-land/    (Horizontal - Defecto)  -> Fondo Naranja (#EE7623) / Texto Blanco (#FFFFFF)
/// 3. res/values-en/      (Vertical - Inglés)     -> Fondo Rojo (#EE3124) / Texto Blanco (#FFFFFF)
/// 4. res/values-en-land/ (Horizontal - Inglés)   -> Fondo Blanco (#FFFFFF) / Texto Verde (#008060)
class AppScenarios {
  static const List<Scenario> all = [
    // 1. Portrait - Defecto (Español): Verde y Blanco
    Scenario(
      text: 'Bienvenido querido usuario :)',
      textColor: Color(0xFFFFFFFF),
      backgroundColor: Color(0xFF008060),
      isLandscape: false,
    ),
    // 2. Landscape - Defecto (Español): Naranja y Blanco
    Scenario(
      text: 'Bienvenido querido usuario en horizontal :)',
      textColor: Color(0xFFFFFFFF),
      backgroundColor: Color(0xFFEE7623),
      isLandscape: true,
    ),
    // 3. Portrait - Inglés: Rojo y Blanco
    Scenario(
      text: 'Welcome, dear user :)',
      textColor: Color(0xFFFFFFFF),
      backgroundColor: Color(0xFFEE3124),
      isLandscape: false,
    ),
    // 4. Landscape - Inglés: Blanco y Verde
    Scenario(
      text: 'Welcome dear user in landscape :)',
      textColor: Color(0xFF008060),
      backgroundColor: Color(0xFFFFFFFF),
      isLandscape: true,
    ),
  ];
}
