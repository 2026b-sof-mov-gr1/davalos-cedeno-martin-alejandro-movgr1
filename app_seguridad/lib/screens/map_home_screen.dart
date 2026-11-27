import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/map_painter.dart';
import '../widgets/quick_contacts_card.dart';
import '../widgets/security_alert_dialog.dart';
import 'instant_story_screen.dart';
import 'settings_screen.dart';

class MapHomeScreen extends StatefulWidget {
  const MapHomeScreen({super.key});

  @override
  State<MapHomeScreen> createState() => _MapHomeScreenState();
}

class _MapHomeScreenState extends State<MapHomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _radarController;

  @override
  void initState() {
    super.initState();
    // Controlador de animación para el pulso y rotación del radar
    _radarController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _radarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      body: Stack(
        children: [
          // 1. Mapa vectorial interactivo a pantalla completa con radar animado
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _radarController,
              builder: (context, child) {
                // Pulso concéntrico (0.0 a 1.0)
                final pulse = _radarController.value;
                // Rotación suave del haz de navegación
                final angle = _radarController.value * 2 * math.pi;

                return CustomPaint(
                  painter: DarkMapPainter(
                    radarAngle: -0.4, // orientación fija hacia noroeste como en el mockup
                    radarPulse: pulse,
                    showBeacon: true,
                    beaconColor: AppTheme.accentPink,
                    radarColor: AppTheme.radarBlue,
                  ),
                  size: size,
                );
              },
            ),
          ),

          // 2. Tarjeta flotante superior izquierda: "Amigos rápidos" con CRUD completo
          const Positioned(
            top: 54,
            left: 18,
            child: QuickContactsCard(),
          ),

          // 3. Controles superiores derechos: Botón de Alerta de Seguridad y Menú Hamburguesa
          Positioned(
            top: 54,
            right: 18,
            child: Column(
              children: [
                // Menú Hamburguesa circular (mockup image.jpeg)
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SettingsScreen(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppTheme.cardDark.withOpacity(0.85),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppTheme.cardBorder,
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _BurgerLine(),
                          SizedBox(height: 3.5),
                          _BurgerLine(),
                          SizedBox(height: 3.5),
                          _BurgerLine(),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // Botón de Alerta / Peligro (triángulo amarillo en tarjeta azul)
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => SecurityAlertDialog.show(context),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFF203C68).withOpacity(0.9),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppTheme.radarBlue.withOpacity(0.7),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.yellowWarning.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.warning_amber_rounded,
                        color: AppTheme.yellowWarning,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 4. Botón inferior centrado: "Instantáneos" (mockup image.jpeg)
          Positioned(
            bottom: 36,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                height: 46,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const InstantStoryScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B2F50),
                    foregroundColor: Colors.white,
                    elevation: 8,
                    shadowColor: Colors.black.withOpacity(0.6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(23),
                      side: BorderSide(
                        color: AppTheme.radarBlue.withOpacity(0.5),
                        width: 1.2,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                  ),
                  child: const Text(
                    'Instantáneos',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BurgerLine extends StatelessWidget {
  const _BurgerLine();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 2.2,
      decoration: BoxDecoration(
        color: AppTheme.accentPink,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
