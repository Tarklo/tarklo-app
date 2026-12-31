import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

void main() {
  testWidgets('a hover fade keeps the hover colour, with no grey on the way', (tester) async {
    // Tests default to a touch device, which never shows hover.
    FocusManager.instance.highlightStrategy = FocusHighlightStrategy.alwaysTraditional;
    addTearDown(() => FocusManager.instance.highlightStrategy = FocusHighlightStrategy.automatic);
    await tester.pumpWidget(
      MaterialApp(
        theme: TarkloTheme.day,
        home: Scaffold(
          body: Center(
            child: TkButton(label: 'Go', variant: TkButtonVariant.ghost, onPressed: () {}),
          ),
        ),
      ),
    );
    final target = tester.element(find.byType(TkButton)).tk.paperSunk;
    Color fill() {
      final box = find.descendant(of: find.byType(AnimatedContainer), matching: find.byType(DecoratedBox));
      return (tester.widget<DecoratedBox>(box.first).decoration as BoxDecoration).color!;
    }

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);

    Future<void> expectCleanFade(Offset to) async {
      await mouse.moveTo(to);
      await tester.pump();
      await tester.pump(); // the first frame of the fade only starts its clock
      await tester.pump(const Duration(milliseconds: 30));
      final mid = fill();
      expect(mid.a, inExclusiveRange(0, 1));
      expect(mid.r, closeTo(target.r, .001));
      expect(mid.g, closeTo(target.g, .001));
      expect(mid.b, closeTo(target.b, .001));
      await tester.pumpAndSettle();
    }

    await expectCleanFade(tester.getCenter(find.byType(TkButton)));
    await expectCleanFade(Offset.zero);
  });
}
