import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/papers/papers_page.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/ui/ui.dart';

import '../features/papers/fakes.dart';

/// The reported bug: on a 380px phone the "Paper options" menu opened off the screen. The button
/// sits at the left edge, low on the page, and the menu hung from the button's right edge and
/// ran down past the bottom. It was TkMenu's placement; this runs the real Papers screen at 380x800.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('the Paper options menu opens on the screen at 380x800', (tester) async {
    tester.view.physicalSize = const Size(380, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final server = FakeServer()
      ..on('GET /papers', (_) => [summaryJson(1, title: 'Unit test')])
      ..on('GET /papers/1', (_) => detailJson(1, target: 12, title: 'Unit test'))
      ..on('GET /banks', (_) => [])
      ..on('GET /questions', (_) => [])
      ..on('GET /assignments/past', (_) => []);
    ApiClient.instance.dio.httpClientAdapter = server;
    final router = GoRouter(
      initialLocation: '/papers',
      routes: [
        GoRoute(
          path: '/papers',
          pageBuilder: (_, state) => const NoTransitionPage(child: Scaffold(body: PapersPage(paperId: null))),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        theme: TarkloTheme.day,
        routerConfig: router,
        builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
      ),
    );
    await tester.pumpAndSettle();

    final button = tester.getRect(find.byTooltip('Paper options'));
    await tester.tap(find.byTooltip('Paper options'));
    await tester.pumpAndSettle();

    for (final label in ['Give to a class', 'Delete paper']) {
      final row = tester.getRect(find.text(label));
      expect(row.left, greaterThanOrEqualTo(0), reason: '$label runs off the left edge: $row');
      expect(row.right, lessThanOrEqualTo(380), reason: '$label runs off the right edge: $row');
      expect(row.top, greaterThanOrEqualTo(0), reason: '$label runs off the top: $row');
      expect(row.bottom, lessThanOrEqualTo(800), reason: '$label runs off the bottom (the button is at ${button.top}): $row');
    }
    expect(tester.takeException(), isNull);
  });
}
