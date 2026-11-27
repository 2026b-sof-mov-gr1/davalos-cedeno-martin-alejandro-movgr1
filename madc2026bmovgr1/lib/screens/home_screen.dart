import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/scenario.dart';
import '../resources/android_resources_bridge.dart';
import '../views/scenario_view.dart';

/// Controlador de pantalla que maneja el ciclo de escenarios:
/// 1. Solicita a la carpeta res/ de Android los valores correspondientes
/// 2. Rota el dispositivo mediante SystemChrome
/// 3. Renderiza la vista ScenarioView (.dart)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Las 4 configuraciones de calificadores Android:
  // 1. res/values/           (Portrait - Español)
  // 2. res/values-land/      (Landscape - Español)
  // 3. res/values-en/        (Portrait - Inglés)
  // 4. res/values-en-land/   (Landscape - Inglés: idioma antes de orientación)
  final List<Map<String, bool>> _qualifierScenarios = const [
    {'isLandscape': false, 'isEnglish': false},
    {'isLandscape': true, 'isEnglish': false},
    {'isLandscape': false, 'isEnglish': true},
    {'isLandscape': true, 'isEnglish': true},
  ];

  int _currentIndex = 0;
  Scenario? _currentScenario;

  @override
  void initState() {
    super.initState();
    _loadScenarioFromAndroidRes();
  }

  Future<void> _loadScenarioFromAndroidRes() async {
    final combo = _qualifierScenarios[_currentIndex];
    final isLandscape = combo['isLandscape']!;
    final isEnglish = combo['isEnglish']!;

    // 1. Obtiene los valores dinámicamente desde android/app/src/main/res/
    final scenario = await AndroidResourcesBridge.fetchFromAndroidRes(
      isLandscape: isLandscape,
      isEnglish: isEnglish,
    );

    // 2. Rota físicamente la pantalla según el calificador de orientación
    if (isLandscape) {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
    }

    if (mounted) {
      setState(() {
        _currentScenario = scenario;
      });
    }
  }

  void _nextScenario() {
    _currentIndex = (_currentIndex + 1) % _qualifierScenarios.length;
    _loadScenarioFromAndroidRes();
  }

  @override
  Widget build(BuildContext context) {
    if (_currentScenario == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // Renderiza la vista Flutter modular (.dart)
    return Scaffold(
      body: ScenarioView(
        scenario: _currentScenario!,
        onTap: _nextScenario,
      ),
    );
  }
}
