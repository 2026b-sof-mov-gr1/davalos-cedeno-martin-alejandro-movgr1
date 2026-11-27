import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.accentPink),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Configuración',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        children: [
          // 1. TARJETA DESTACADA: "Personalizar atajo de hardware" (mockup 3.jpeg)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.cardDark.withOpacity(0.9),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppTheme.accentPink,
                width: 1.8,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.accentPink.withOpacity(0.2),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(
                      child: Text(
                        'Personalizar atajo\nde hardware',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimary,
                          height: 1.25,
                        ),
                      ),
                    ),
                    // Icono de smartphone con rayo / engranaje en rosa neón
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.accentPink.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.phonelink_setup_rounded,
                        color: AppTheme.accentPink,
                        size: 32,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Configura un acceso rápido con los botones físicos de tu teléfono. Por ejemplo, presiona el botón de encendido cuatro veces para enviar una alerta inmediata a tus contactos de confianza.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppTheme.textSecondary,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Atajo configurado: 4 pulsaciones en botón de encendido'),
                          backgroundColor: AppTheme.cardDark,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.accentPink,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 3,
                    ),
                    child: const Text(
                      'Configurar',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 2. Tarjeta "Contactos de emergencia"
          _buildSettingsOption(
            context,
            title: 'Contactos de emergencia',
            subtitle: 'Configura un alerta SOS de desvío por llamadas y enviar contenidos de emergencia.',
            icon: Icons.contact_phone_outlined,
          ),

          const SizedBox(height: 14),

          // 3. Tarjeta "Zonas seguras"
          _buildSettingsOption(
            context,
            title: 'Zonas seguras',
            subtitle: 'Configura un perímetro de geocercas seguras para notificación automática.',
            icon: Icons.shield_outlined,
          ),

          const SizedBox(height: 14),

          // 4. Tarjeta "Notificaciones"
          _buildSettingsOption(
            context,
            title: 'Notificaciones',
            subtitle: 'Gestiona la frecuencia y nivel sonoro de las alertas preventivas.',
            icon: Icons.notifications_none_rounded,
          ),

          const SizedBox(height: 14),

          // 5. Tarjeta "Privacidad"
          _buildSettingsOption(
            context,
            title: 'Privacidad',
            subtitle: 'Protección de datos cifrados de geolocalización y punto de visibilidad.',
            icon: Icons.lock_outline_rounded,
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSettingsOption(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.cardDark.withOpacity(0.7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.cardBorder.withOpacity(0.7),
          width: 1.1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.radarBlue, size: 24),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppTheme.textSecondary.withOpacity(0.8),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppTheme.textMuted,
            size: 22,
          ),
        ],
      ),
    );
  }
}
