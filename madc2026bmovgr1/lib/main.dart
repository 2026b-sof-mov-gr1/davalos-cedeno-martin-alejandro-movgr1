import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Proyecto01App());
}

class Proyecto01App extends StatelessWidget {
  const Proyecto01App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Proyecto 01 - Calificadores de Recursos',
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
