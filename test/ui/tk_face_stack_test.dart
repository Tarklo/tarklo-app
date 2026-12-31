import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import 'language_setup.dart';

TkPerson _p(int i) => (initials: 'S$i', seed: '$i', name: 'Student $i');

Future<void> _pump(WidgetTester tester, TkFaceStack stack) => tester.pumpWidget(
  MaterialApp(
    theme: TarkloTheme.day,
    home: Scaffold(body: Center(child: stack)),
  ),
);

void main() {
  useLanguages();

  testWidgets('no chip when everyone fits', (tester) async {
    await _pump(tester, TkFaceStack(people: [for (var i = 0; i < 4; i++) _p(i)]));
    expect(find.byType(TkMoreChip), findsNothing);
  });

  testWidgets('the chip opens the full list', (tester) async {
    await _pump(tester, TkFaceStack(people: [for (var i = 0; i < 6; i++) _p(i)]));
    await tester.tap(find.text('+2'));
    await tester.pumpAndSettle();
    expect(find.text('6 people'), findsOneWidget);
    expect(find.text('Student 5'), findsOneWidget);
  });

  testWidgets('a preview loads everyone, and offers a retry when it cannot', (tester) async {
    var calls = 0;
    await _pump(
      tester,
      TkFaceStack(people: [for (var i = 0; i < 4; i++) _p(i)], total: 7, loadAll: () async => ++calls == 1 ? throw Exception('offline') : [for (var i = 0; i < 7; i++) _p(i)]),
    );
    await tester.tap(find.text('+3'));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't load the list."), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Student 6'), findsOneWidget);
  });
}
