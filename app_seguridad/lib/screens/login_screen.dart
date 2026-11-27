import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/map_painter.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OtpScreen(email: _emailController.text.trim()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      body: Stack(
        children: [
          // Fondo con textura de mapa vectorial tenue
          Positioned.fill(
            child: Opacity(
              opacity: 0.22,
              child: CustomPaint(
                painter: DarkMapPainter(showBeacon: false),
                size: size,
              ),
            ),
          ),

          // Capa de degradado para resaltar los elementos
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xB309101D),
                    Color(0xE609101D),
                    AppTheme.backgroundDark,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // Contenido principal
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 60),

                    // Título estilizado bicolor (mockup 2.jpeg)
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          height: 1.25,
                        ),
                        children: [
                          TextSpan(
                            text: 'Bienvenido',
                            style: TextStyle(color: AppTheme.textPrimary),
                          ),
                          TextSpan(
                            text: '/a\n',
                            style: TextStyle(color: AppTheme.accentPink),
                          ),
                          TextSpan(
                            text: 'a ',
                            style: TextStyle(color: AppTheme.textPrimary),
                          ),
                          TextSpan(
                            text: 'la ',
                            style: TextStyle(color: AppTheme.accentPink),
                          ),
                          TextSpan(
                            text: 'app',
                            style: TextStyle(color: AppTheme.textPrimary),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Subtítulo
                    const Text(
                      'Ingresa tu correo para comenzar.',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 48),

                    // Campo de entrada de correo con estilo idéntico al mockup
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.cardDark.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppTheme.cardBorder,
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 16,
                        ),
                        decoration: InputDecoration(
                          hintText: 'correo@ejemplo.com',
                          hintStyle: TextStyle(
                            color: AppTheme.textMuted.withOpacity(0.9),
                            fontSize: 15,
                          ),
                          prefixIcon: const Icon(
                            Icons.mail_outline_rounded,
                            color: AppTheme.textSecondary,
                            size: 22,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 18,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Por favor ingresa un correo válido';
                          }
                          if (!value.contains('@') || !value.contains('.')) {
                            return 'Formato de correo no válido';
                          }
                          return null;
                        },
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Botón Continuar en píldora rosa
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _onContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentPink,
                          foregroundColor: Colors.white,
                          elevation: 6,
                          shadowColor: AppTheme.accentPinkGlow,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Continuar',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ),

                    const Spacer(),

                    // Indicador inferior estético
                    Center(
                      child: Text(
                        'Protección de datos & Geolocalización Segura',
                        style: TextStyle(
                          color: AppTheme.textMuted.withOpacity(0.6),
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
