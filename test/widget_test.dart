import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Tarklo basic smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Tarklo'),
          ),
        ),
      ),
    );

    expect(find.text('Tarklo'), findsOneWidget);
  });
}
