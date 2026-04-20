import 'package:flutter_test/flutter_test.dart';

import 'package:parcial_2_datos_abiertos/main.dart';

void main() {
  testWidgets('Carga el dashboard principal', (WidgetTester tester) async {
    await tester.pumpWidget(const ParcialApp());

    expect(find.text('Dashboard API Colombia'), findsOneWidget);
  });
}
