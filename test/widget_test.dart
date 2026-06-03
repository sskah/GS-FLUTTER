// Teste básico de fumaça (smoke test) do ColdOrbit MedTrack.

import 'package:flutter_test/flutter_test.dart';

import 'package:coldorbit_medtrack/main.dart';

void main() {
  testWidgets('App inicia na splash e avança para a introdução', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ColdOrbitMedTrackApp());

    // A tela de splash deve mostrar o nome do aplicativo.
    expect(find.text('ColdOrbit MedTrack'), findsOneWidget);

    // Dispara o timer da splash e conclui a transição para a introdução.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Já na introdução, o título da primeira página deve aparecer.
    expect(find.text('Rastreio com dados satelitais'), findsOneWidget);
  });
}
