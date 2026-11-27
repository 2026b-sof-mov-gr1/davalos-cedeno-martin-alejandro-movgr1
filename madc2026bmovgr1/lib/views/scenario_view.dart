import 'package:flutter/material.dart';
import '../models/scenario.dart';

/// Vista Flutter (.dart) encargada de presentar en pantalla
/// los recursos leídos directamente desde las carpetas nativas res/ de Android:
/// - Texto: R.string.tv_message
/// - Color de texto: R.color.colorText
/// - Color de fondo: R.color.colorBackground
class ScenarioView extends StatelessWidget {
  final Scenario scenario;
  final VoidCallback onTap;

  const ScenarioView({
    super.key,
    required this.scenario,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        color: scenario.backgroundColor,
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
        child: Center(
          child: Text(
            scenario.text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: scenario.textColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
