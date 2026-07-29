import 'package:flutter_test/flutter_test.dart';

import 'package:app_aseguramiento/main.dart';

void main() {
  testWidgets('La app arranca en Inicio con la navegación inferior', (WidgetTester tester) async {
    await tester.pumpWidget(const AppAseguramiento());
    await tester.pumpAndSettle();

    expect(find.text('Hola, Andrés Felipe'), findsOneWidget);
    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Solicitudes'), findsOneWidget);
  });
}
