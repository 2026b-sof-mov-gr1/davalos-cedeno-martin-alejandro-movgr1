import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'map_home_screen.dart';

class OtpScreen extends StatefulWidget {
  final String email;
  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  // 8 casillas como en el mockup (2 filas de 4 casillas)
  final List<String> _digits = ['1', '2', '3', '4', '5', '6', '', ''];
  int _activeBoxIndex = 2; // Simula el cursor activo en la casilla 3 como en el mockup

  void _onKeyPress(String val) {
    setState(() {
      for (int i = 0; i < _digits.length; i++) {
        if (_digits[i].isEmpty) {
          _digits[i] = val;
          _activeBoxIndex = (i + 1 < _digits.length) ? i + 1 : i;
          break;
        }
      }
    });
  }

  void _onBackspace() {
    setState(() {
      for (int i = _digits.length - 1; i >= 0; i--) {
        if (_digits[i].isNotEmpty) {
          _digits[i] = '';
          _activeBoxIndex = i;
          break;
        }
      }
    });
  }

  void _onVerify() {
    // Navegar a la pantalla principal del Mapa
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MapHomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            // Barra superior con botón de regreso
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: AppTheme.accentPink,
                    size: 24,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // Título principal
                    const Text(
                      'Verificación OTP',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Código de seguridad',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Ingresa el código que enviamos\na tu correo.',
                      style: TextStyle(
                        fontSize: 15,
                        color: AppTheme.textSecondary.withOpacity(0.9),
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Matriz de 8 casillas OTP (2 filas de 4 casillas como en mockup 2.jpeg)
                    Center(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildOtpBox(0),
                              const SizedBox(width: 12),
                              _buildOtpBox(1),
                              const SizedBox(width: 12),
                              _buildOtpBox(2),
                              const SizedBox(width: 12),
                              _buildOtpBox(3),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildOtpBox(4),
                              const SizedBox(width: 12),
                              _buildOtpBox(5),
                              const SizedBox(width: 12),
                              _buildOtpBox(6),
                              const SizedBox(width: 12),
                              _buildOtpBox(7),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Enlace Reenviar
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            '¿No recibiste el código? ',
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Código reenviado a ${widget.email}'),
                                  backgroundColor: AppTheme.cardDark,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              );
                            },
                            child: const Text(
                              'Reenviar',
                              style: TextStyle(
                                color: AppTheme.accentPink,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 36),

                    // Botón Ingresar
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _onVerify,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentPink,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 6,
                          shadowColor: AppTheme.accentPinkGlow,
                        ),
                        child: const Text(
                          'Ingresar',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Teclado numérico interactivo embebido
                    _buildInteractiveKeypad(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOtpBox(int index) {
    final value = _digits[index];
    final isActive = index == _activeBoxIndex;

    return Container(
      width: 58,
      height: 62,
      decoration: BoxDecoration(
        color: AppTheme.cardDark.withOpacity(0.8),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isActive ? AppTheme.accentPink : AppTheme.cardBorder,
          width: isActive ? 2.0 : 1.2,
        ),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppTheme.accentPink.withOpacity(0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                )
              ]
            : [],
      ),
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          if (isActive && value.isEmpty)
            Container(
              width: 2,
              height: 24,
              color: AppTheme.accentPink,
            ),
        ],
      ),
    );
  }

  Widget _buildInteractiveKeypad() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['1', '2', '3'].map((k) => _keyButton(k)).toList(),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['4', '5', '6'].map((k) => _keyButton(k)).toList(),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['7', '8', '9'].map((k) => _keyButton(k)).toList(),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 70),
              _keyButton('0'),
              SizedBox(
                width: 70,
                height: 48,
                child: IconButton(
                  icon: const Icon(
                    Icons.backspace_outlined,
                    color: AppTheme.textSecondary,
                  ),
                  onPressed: _onBackspace,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _keyButton(String val) {
    return InkWell(
      onTap: () => _onKeyPress(val),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 70,
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.04),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(
          val,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
      ),
    );
  }
}
