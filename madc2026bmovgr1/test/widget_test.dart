import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto01/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const Proyecto01App());
    expect(find.byType(Proyecto01App), findsOneWidget);
  });
}
