import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/papers/state/paper_logic.dart';
import 'package:tarklo/features/papers/widgets/paper_preview.dart';
import 'package:tarklo/ui/ui.dart';

import 'fakes.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  PaperDetail paper() {
    final d = PaperDetail.fromJson(detailJson(1));
    return withSections(d, [
      d.sections[0].copyWith(
        items: [
          question(1),
          QuestionSummary.fromJson(fillBlankJson(2, working: 'optional')),
        ],
      ),
      d.sections[1].copyWith(items: [QuestionSummary.fromJson(matchJson(3)), QuestionSummary.fromJson(matchJson(4, matrix: true)), QuestionSummary.fromJson(orderingJson(5))]),
      d.sections[2].copyWith(items: [QuestionSummary.fromJson(groupJson(7))]),
    ]);
  }

  Future<void> pump(WidgetTester tester, {required bool showKey, double width = 900}) async {
    tester.view.physicalSize = Size(width, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: TarkloTheme.day,
        home: Scaffold(
          body: SingleChildScrollView(
            child: PaperSheet(paper: paper(), showKey: showKey, setB: false),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder rich(String text) => find.textContaining(text, findRichText: true);

  testWidgets('the sheet prints every type, groups under one number, and working boxes', (tester) async {
    await pump(tester, showKey: false);
    expect(rich('(1) ________'), findsOneWidget);
    expect(find.text('List I'), findsNWidgets(2));
    expect(find.text('A. Current'), findsNWidgets(2));
    expect(find.text('iii. ampere'), findsNWidgets(2));
    expect(find.textContaining('Matrix match'), findsOneWidget);
    expect(find.text('Write the correct sequence: ____________'), findsOneWidget);
    expect(find.text('Series circuit'), findsOneWidget);
    expect(find.text('(a)'), findsOneWidget);
    expect(find.text('(c)'), findsOneWidget);
    expect(find.text('6.'), findsOneWidget, reason: 'the group is question 6');
    expect(find.text('7.'), findsNothing);
    // The blanks question (optional) and the group's numerical part (required) ask for working.
    expect(find.text('Show your working'), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('with the answer key, answers sit in place and the working boxes go', (tester) async {
    await pump(tester, showKey: true);
    expect(rich('the ampere, and'), findsOneWidget);
    expect(find.text('Answer: A–iii, B–iv, C–i'), findsOneWidget);
    expect(find.text('Answer: A–iii; B–ii, iv; C–i'), findsOneWidget);
    expect(find.textContaining('Answer: '), findsNWidgets(5), reason: 'two matches, the sequence, and the group parts (b) and (c)');
    expect(find.text('Show your working'), findsNothing);
    expect(find.text('Write the correct sequence: ____________'), findsNothing);
  });

  testWidgets('the sheet holds up on a phone', (tester) async {
    await pump(tester, showKey: false, width: 380);
    expect(tester.takeException(), isNull);
  });
}
