import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Pintor personalizado para renderizar un mapa vectorial nocturno estético
/// y un radar dinámico similar al mostrado en los mockups.
class DarkMapPainter extends CustomPainter {
  final double radarAngle;
  final double radarPulse;
  final bool showBeacon;
  final Color beaconColor;
  final Color radarColor;

  DarkMapPainter({
    this.radarAngle = 0.0,
    this.radarPulse = 1.0,
    this.showBeacon = true,
    this.beaconColor = AppTheme.accentPink,
    this.radarColor = AppTheme.radarBlue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // 1. Fondo base del terreno
    final bgPaint = Paint()..color = const Color(0xFF0B1422);
    canvas.drawRect(rect, bgPaint);

    // 2. Zona de lago o agua (área orgánica)
    final waterPaint = Paint()
      ..color = const Color(0xFF0F1C30)
      ..style = PaintingStyle.fill;

    final waterPath = Path();
    waterPath.moveTo(size.width * 0.35, size.height * 0.3);
    waterPath.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.25,
      size.width * 0.65,
      size.height * 0.35,
    );
    waterPath.quadraticBezierTo(
      size.width * 0.6,
      size.height * 0.55,
      size.width * 0.45,
      size.height * 0.5,
    );
    waterPath.quadraticBezierTo(
      size.width * 0.3,
      size.height * 0.45,
      size.width * 0.35,
      size.height * 0.3,
    );
    canvas.drawPath(waterPath, waterPaint);

    // 3. Red de carreteras y calles vectoriales
    final roadPaint = Paint()
      ..color = const Color(0xFF1D2F4B)
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke;

    final roadHighlightPaint = Paint()
      ..color = const Color(0xFF284166)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    // Calles principales
    final mainRoads = Path();
    // Vía diagonal principal 1
    mainRoads.moveTo(-20, size.height * 0.15);
    mainRoads.quadraticBezierTo(
      size.width * 0.4,
      size.height * 0.25,
      size.width + 20,
      size.height * 0.28,
    );
    // Vía diagonal principal 2
    mainRoads.moveTo(-20, size.height * 0.45);
    mainRoads.cubicTo(
      size.width * 0.3,
      size.height * 0.5,
      size.width * 0.7,
      size.height * 0.38,
      size.width + 20,
      size.height * 0.55,
    );
    // Vía vertical sinuosa
    mainRoads.moveTo(size.width * 0.45, -20);
    mainRoads.cubicTo(
      size.width * 0.48,
      size.height * 0.35,
      size.width * 0.38,
      size.height * 0.65,
      size.width * 0.5,
      size.height + 20,
    );
    // Vía inferior
    mainRoads.moveTo(-20, size.height * 0.75);
    mainRoads.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.7,
      size.width + 20,
      size.height * 0.85,
    );
    canvas.drawPath(mainRoads, roadPaint);
    canvas.drawPath(mainRoads, roadHighlightPaint);

    // Calles secundarias (red reticular urbana)
    final secondaryRoadPaint = Paint()
      ..color = const Color(0xFF16253C)
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final subRoads = Path();
    subRoads.moveTo(size.width * 0.1, size.height * 0.1);
    subRoads.lineTo(size.width * 0.35, size.height * 0.45);
    subRoads.lineTo(size.width * 0.75, size.height * 0.5);

    subRoads.moveTo(size.width * 0.7, size.height * 0.15);
    subRoads.lineTo(size.width * 0.85, size.height * 0.4);
    subRoads.lineTo(size.width * 0.6, size.height * 0.75);

    subRoads.moveTo(size.width * 0.2, size.height * 0.6);
    subRoads.lineTo(size.width * 0.5, size.height * 0.7);
    subRoads.lineTo(size.width * 0.4, size.height * 0.95);

    subRoads.moveTo(size.width * 0.15, size.height * 0.85);
    subRoads.lineTo(size.width * 0.8, size.height * 0.88);

    canvas.drawPath(subRoads, secondaryRoadPaint);

    // 4. Zona de Radar circular en el centro
    final center = Offset(size.width * 0.5, size.height * 0.5);
    final baseRadius = size.width * 0.38;

    // Círculo exterior translúcido
    final radarFillPaint = Paint()
      ..color = radarColor.withOpacity(0.18)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, baseRadius, radarFillPaint);

    // Anillo exterior con borde suave
    final radarBorderPaint = Paint()
      ..color = radarColor.withOpacity(0.65)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, baseRadius, radarBorderPaint);

    // Anillos concéntricos de pulso
    final pulseRadius = baseRadius * (0.3 + 0.7 * radarPulse);
    final pulsePaint = Paint()
      ..color = radarColor.withOpacity(math.max(0.0, 0.4 * (1.0 - radarPulse)))
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, pulseRadius, pulsePaint);

    // Ejes tenues en cruz
    final crossPaint = Paint()
      ..color = radarColor.withOpacity(0.25)
      ..strokeWidth = 1.0;
    canvas.drawLine(
      Offset(center.dx - baseRadius, center.dy),
      Offset(center.dx + baseRadius, center.dy),
      crossPaint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - baseRadius),
      Offset(center.dx, center.dy + baseRadius),
      crossPaint,
    );

    // 5. Aguja / Flecha de Navegación o Pin Central
    if (showBeacon) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(radarAngle);

      final beaconShadowPaint = Paint()
        ..color = beaconColor.withOpacity(0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      
      final arrowPath = Path();
      arrowPath.moveTo(0, -18);
      arrowPath.lineTo(13, 14);
      arrowPath.lineTo(0, 8);
      arrowPath.lineTo(-13, 14);
      arrowPath.close();

      canvas.drawPath(arrowPath, beaconShadowPaint);

      final beaconPaint = Paint()
        ..color = beaconColor
        ..style = PaintingStyle.fill;
      canvas.drawPath(arrowPath, beaconPaint);

      // Borde blanco fino en la flecha
      final arrowStroke = Paint()
        ..color = Colors.white.withOpacity(0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0;
      canvas.drawPath(arrowPath, arrowStroke);

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant DarkMapPainter oldDelegate) {
    return oldDelegate.radarAngle != radarAngle ||
        oldDelegate.radarPulse != radarPulse ||
        oldDelegate.showBeacon != showBeacon;
  }
}
