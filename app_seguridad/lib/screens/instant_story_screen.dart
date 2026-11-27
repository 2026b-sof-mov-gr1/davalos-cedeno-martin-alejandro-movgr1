import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/map_painter.dart';
import 'instant_location_screen.dart';

class InstantStoryScreen extends StatefulWidget {
  const InstantStoryScreen({super.key});

  @override
  State<InstantStoryScreen> createState() => _InstantStoryScreenState();
}

class _InstantStoryScreenState extends State<InstantStoryScreen>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _placeholderAnimationController;
  final TextEditingController _messageController = TextEditingController();
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    // 1. Animación del indicador de progreso de la historia (0.0 a 1.0 en 6 segundos)
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..forward();

    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (mounted) Navigator.pop(context);
      }
    });

    // 2. Animación de zoom / paneo suave para el placeholder visual de la historia (efecto Ken Burns)
    _placeholderAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _progressController.dispose();
    _placeholderAnimationController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. PLACEHOLDER DE VIDEO / HISTORIA CON ANIMACIÓN (mockup 4.jpeg)
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _placeholderAnimationController,
              builder: (context, child) {
                // Escala sutil de 1.0 a 1.06 simulando movimiento cinematográfico de cámara
                final scale = 1.0 + (_placeholderAnimationController.value * 0.06);
                return Transform.scale(
                  scale: scale,
                  child: child,
                );
              },
              child: _buildStoryVisualPlaceholder(size),
            ),
          ),

          // Capa de viñeta oscura para legibilidad
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0x99000000),
                    Colors.transparent,
                    Color(0xB3000000),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // 2. ENCABEZADO SUPERIOR: BARRAS DE PROGRESO Y USUARIO
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              child: Column(
                children: [
                  // Barras segmentadas de progreso (2 historias)
                  Row(
                    children: [
                      Expanded(
                        child: AnimatedBuilder(
                          animation: _progressController,
                          builder: (context, _) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: _progressController.value,
                                backgroundColor: Colors.white.withOpacity(0.3),
                                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                                minHeight: 3.5,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: 0.0,
                            backgroundColor: Colors.white.withOpacity(0.3),
                            minHeight: 3.5,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Info del usuario: Avatar, Nombre, Tiempo y Cerrar
                  Row(
                    children: [
                      // Avatar circular del contacto
                      Container(
                        padding: const EdgeInsets.all(1.5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.accentPink, width: 2),
                        ),
                        child: const CircleAvatar(
                          radius: 18,
                          backgroundColor: Color(0xFF2C3E50),
                          child: Icon(Icons.person, color: Colors.white, size: 22),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Martin Paralez',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                            ),
                          ),
                          Text(
                            'Hace 5 min',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close_rounded, color: Colors.white, size: 26),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 3. WIDGET FLOTANTE DE MINI-MAPA: "Ubicación del video" (mockup 4.jpeg)
          Positioned(
            bottom: 96,
            left: 20,
            child: GestureDetector(
              onTap: () {
                _progressController.stop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const InstantLocationScreen(),
                  ),
                ).then((_) {
                  if (mounted) _progressController.forward();
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.cardDark.withOpacity(0.88),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: AppTheme.radarBlue.withOpacity(0.6)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Mini mapa circular con pin rosa
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.accentPink, width: 2),
                      ),
                      child: ClipOval(
                        child: CustomPaint(
                          painter: DarkMapPainter(
                            showBeacon: false,
                            radarColor: AppTheme.accentPink,
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.location_on_rounded,
                              color: AppTheme.accentPink,
                              size: 24,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'Ubicación del video',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AppTheme.textSecondary,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 4. BARRA DE INTERACCIÓN INFERIOR: Enviar mensaje y Like (mockup 4.jpeg)
          Positioned(
            bottom: 24,
            left: 18,
            right: 18,
            child: Row(
              children: [
                // Campo de texto estilo píldora
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Enviar un mensaje',
                        hintStyle: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Botón interactivo de Like (corazón)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isLiked = !_isLiked;
                    });
                  },
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.18),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Icon(
                      _isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      color: _isLiked ? AppTheme.accentPink : Colors.white,
                      size: 26,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Placeholder visual animado para la historia urbana nocturna
  Widget _buildStoryVisualPlaceholder(Size size) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0D1626),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Patrón geométrico urbano nocturno
          CustomPaint(
            painter: DarkMapPainter(showBeacon: false),
          ),

          // Silueta estilizada de noche con farolas y personaje caminando
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.radarBlue.withOpacity(0.15),
                    border: Border.all(color: AppTheme.radarBlue.withOpacity(0.4), width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.radarBlue.withOpacity(0.3),
                        blurRadius: 30,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.directions_walk_rounded,
                    color: Colors.white70,
                    size: 72,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.videocam_rounded, color: AppTheme.accentPink, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Video en vivo registrado por Martin',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
