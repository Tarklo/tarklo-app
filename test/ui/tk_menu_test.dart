import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

/// A menu whose button sits where a page puts it: [alignment] across a [width] x 800 screen.
Future<void> pumpMenu(
  WidgetTester tester, {
  required double width,
  required Alignment alignment,
  double menuWidth = 220,
  bool alignRight = true,
  bool above = false,
  EdgeInsets padding = const EdgeInsets.all(16),
}) async {
  tester.view.physicalSize = Size(width, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: TarkloTheme.day,
      home: Scaffold(
        body: Padding(
          padding: padding,
          child: Align(
            alignment: alignment,
            child: TkMenu(
              width: menuWidth,
              alignRight: alignRight,
              above: above,
              items: [
                TkMenuItem(label: 'Give to a class', icon: LucideIcons.send, onTap: () {}),
                const TkMenuItem.divider(),
                TkMenuItem(label: 'Delete paper', icon: LucideIcons.trash2, danger: true, onTap: () {}),
              ],
              builder: (context, open, isOpen) => TkIconButton(icon: LucideIcons.ellipsis, label: 'Paper options', active: isOpen, onPressed: open),
            ),
          ),
        ),
      ),
    ),
  );
}

/// The panel's outer edge: the box that holds the rows, with its border and padding.
Rect panel(WidgetTester tester) {
  final scroll = find.ancestor(of: find.text('Give to a class'), matching: find.byType(SingleChildScrollView)).first;
  return tester.getRect(find.ancestor(of: scroll, matching: find.byType(Container)).first);
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  /// The menu opened from the button, and the panel it drew.
  Future<Rect> open(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Paper options'));
    await tester.pumpAndSettle();
    expect(find.text('Give to a class'), findsOneWidget);
    expect(tester.takeException(), isNull);
    return panel(tester);
  }

  group('TkMenu on a 380px phone', () {
    testWidgets('Paper options at the left of the page stays on the screen', (tester) async {
      // The paper detail puts the buttons under the title, at the left edge, on a phone.
      await pumpMenu(tester, width: 380, alignment: Alignment.topLeft);
      final r = await open(tester);
      expect(r.left, greaterThanOrEqualTo(0), reason: 'the menu runs off the left edge: $r');
      expect(r.right, lessThanOrEqualTo(380), reason: 'the menu runs off the right edge: $r');
      expect(r.width, 220, reason: 'it keeps its width when there is room');
    });

    testWidgets('a menu that hangs to the right of a button at the right edge slides back', (tester) async {
      await pumpMenu(tester, width: 380, alignment: Alignment.topRight, alignRight: false);
      final r = await open(tester);
      expect(r.left, greaterThanOrEqualTo(0));
      expect(r.right, lessThanOrEqualTo(380), reason: 'the menu runs off the right edge: $r');
    });

    testWidgets('a menu that opens upward from a button at the bottom left stays on the screen', (tester) async {
      await pumpMenu(tester, width: 380, alignment: Alignment.bottomLeft, above: true);
      final r = await open(tester);
      expect(r.left, greaterThanOrEqualTo(0), reason: '$r');
      expect(r.right, lessThanOrEqualTo(380), reason: '$r');
      expect(r.top, greaterThanOrEqualTo(0), reason: '$r');
    });

    testWidgets('a button near the bottom opens its menu upward even though it was asked to open down', (tester) async {
      await pumpMenu(tester, width: 380, alignment: Alignment.bottomLeft, padding: const EdgeInsets.fromLTRB(16, 16, 16, 100));
      final button = tester.getRect(find.byTooltip('Paper options'));
      final r = await open(tester);
      expect(r.bottom, lessThanOrEqualTo(button.top), reason: 'it should sit above the button: $r');
      expect(r.top, greaterThanOrEqualTo(0));
    });

    testWidgets('a button near the top opens its menu down even though it was asked to open up', (tester) async {
      await pumpMenu(tester, width: 380, alignment: Alignment.topLeft, above: true);
      final button = tester.getRect(find.byTooltip('Paper options'));
      final r = await open(tester);
      expect(r.top, greaterThanOrEqualTo(button.bottom), reason: 'it should sit below the button: $r');
      expect(r.bottom, lessThanOrEqualTo(800));
    });

    testWidgets('with room below, a menu stays below its button', (tester) async {
      await pumpMenu(tester, width: 380, alignment: Alignment.topLeft);
      final button = tester.getRect(find.byTooltip('Paper options'));
      final r = await open(tester);
      expect(r.top, greaterThanOrEqualTo(button.bottom));
    });

    testWidgets('a screen narrower than the menu shrinks it to fit', (tester) async {
      await pumpMenu(tester, width: 300, alignment: Alignment.topLeft, menuWidth: 320);
      final r = await open(tester);
      expect(r.left, greaterThanOrEqualTo(0), reason: '$r');
      expect(r.right, lessThanOrEqualTo(300), reason: '$r');
    });

    testWidgets('the menu keeps a little air from the edge', (tester) async {
      await pumpMenu(tester, width: 380, alignment: Alignment.topLeft, padding: EdgeInsets.zero);
      final r = await open(tester);
      expect(r.left, 8);
    });
  });

  group('TkMenu on a desktop', () {
    testWidgets('hangs from the right edge of its button, as before', (tester) async {
      await pumpMenu(tester, width: 1280, alignment: Alignment.topRight);
      final button = tester.getRect(find.byTooltip('Paper options'));
      final r = await open(tester);
      expect(r.right, closeTo(button.right, .5));
      expect(r.width, 220);
    });

    testWidgets('hangs from the left edge when it is told to', (tester) async {
      await pumpMenu(tester, width: 1280, alignment: Alignment.topLeft, alignRight: false);
      final button = tester.getRect(find.byTooltip('Paper options'));
      final r = await open(tester);
      expect(r.left, closeTo(button.left, .5));
    });

    testWidgets('a button with room on both sides is not moved', (tester) async {
      await pumpMenu(tester, width: 1280, alignment: Alignment.center);
      final button = tester.getRect(find.byTooltip('Paper options'));
      final r = await open(tester);
      expect(r.right, closeTo(button.right, .5));
    });
  });
}
