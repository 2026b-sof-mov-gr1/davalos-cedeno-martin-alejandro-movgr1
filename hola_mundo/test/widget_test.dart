import 'package:flutter_test/flutter_test.dart';
import 'package:hola_mundo/main.dart';

void main() {
  testWidgets('Verificar Hola Mundo', (WidgetTester tester) async {
    await tester.pumpWidget(const MiApp());

    expect(find.text('¡Hola Mundo!'), findsOneWidget);
  });
}
