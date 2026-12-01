import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/banks/widgets/type_tabs.dart';
import 'package:tarklo/ui/ui.dart';

Future<ValueNotifier<ItemType?>> pump(WidgetTester tester, double width) async {
  tester.view.physicalSize = const Size(2000, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final selected = ValueNotifier<ItemType?>(null);
  addTearDown(selected.dispose);
  await tester.pumpWidget(
    MaterialApp(
      theme: TarkloTheme.day,
      builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: width,
            child: ValueListenableBuilder<ItemType?>(
              valueListenable: selected,
              builder: (_, value, _) => TypeTabsStrip(
                child: TypeTabs(selected: value, total: 20, counts: const {}, onChanged: (t) => selected.value = t),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return selected;
}

double offset(WidgetTester tester) => tester.state<ScrollableState>(find.byType(Scrollable)).position.pixels;

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('a narrow strip scrolls sideways with the mouse wheel', (tester) async {
    await pump(tester, 420);
    expect(offset(tester), 0);
    final mouse = TestPointer(1, PointerDeviceKind.mouse);
    await tester.sendEventToBinding(mouse.hover(tester.getCenter(find.byType(TypeTabsStrip))));
    await tester.sendEventToBinding(mouse.scroll(const Offset(0, 200)));
    await tester.pumpAndSettle();
    expect(offset(tester), greaterThan(0));
  });

  testWidgets('choosing the last tab scrolls it into view', (tester) async {
    final selected = await pump(tester, 420);
    selected.value = ItemType.values.last;
    await tester.pumpAndSettle();
    expect(offset(tester), greaterThan(0));
    expect(ItemType.values.last.isGroup, isTrue);
    expect(tester.getRect(find.text('Groups')).right, lessThanOrEqualTo(420));
  });

  testWidgets('a wide strip does not scroll', (tester) async {
    await pump(tester, 1600);
    expect(tester.state<ScrollableState>(find.byType(Scrollable)).position.maxScrollExtent, 0);
  });
}
