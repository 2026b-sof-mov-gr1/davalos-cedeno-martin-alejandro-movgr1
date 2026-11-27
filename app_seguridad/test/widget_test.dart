import 'package:flutter_test/flutter_test.dart';
import 'package:app_seguridad/main.dart';

void main() {
  testWidgets('Carga inicial de la app de seguridad y verificación de bienvenida', (WidgetTester tester) async {
    await tester.pumpWidget(const SecurityApp());
    expect(find.text('Ingresa tu correo para comenzar.'), findsOneWidget);
    expect(find.text('Continuar'), findsOneWidget);
  });
}
