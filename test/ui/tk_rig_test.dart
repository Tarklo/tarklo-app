import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/ui/tk_rig.dart';
import 'package:tarklo/ui/tk_rig_motion.dart';

Set<String> _parts(List<RigNode> nodes) => {for (final n in nodes) ...[if (n.part != null) n.part!, ..._parts(n.children)]};

List<RigNode> _named(List<RigNode> nodes, String c) => [for (final n in nodes) ...[if (n.classes.contains(c)) n, ..._named(n.children, c)]];

void main() {
  testWidgets('every part a state shows is in the rig, by day and evening', (tester) async {
    await tester.runAsync(TkRigs.load);
    for (final evening in [false, true]) {
      for (final who in rigParts.keys) {
        final have = _parts(TkRigs.peek(who, evening: evening)!);
        for (final state in rigParts[who]!.entries) {
          expect(have, containsAll(state.value.split(' ')), reason: '$who ${state.key}');
        }
      }
    }
  });

  testWidgets('numbered parts are staggered', (tester) async {
    await tester.runAsync(TkRigs.load);
    final folio = TkRigs.peek('folio', evening: false)!, doodle = TkRigs.peek('doodle', evening: false)!;
    List<int> delays(String who, String state, List<RigNode> nodes, String c) => [for (final n in _named(nodes, c)) rigAnims(who, state, n.classes).first.delay];
    expect(delays('folio', 'working', folio, 'fp'), [0, 40, 80, 120, 160, 200]);
    expect(delays('folio', 'processing', folio, 'tab'), [0, 120, 240, 360]);
    expect(delays('doodle', 'done', doodle, 'st'), [0, 80, 160, 240]);
  });

  testWidgets('every state plays, changes to the next and rests after done', (tester) async {
    await tester.runAsync(TkRigs.load);
    for (final who in rigParts.keys) {
      for (final state in [...rigParts[who]!.keys, 'done']) {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(child: TkRig(who: who, state: state, size: 56, evening: false, still: const SizedBox())),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pump(const Duration(milliseconds: 900));
        expect(tester.takeException(), isNull, reason: '$who $state');
      }
      // `done` plays once: nothing is left ticking.
      await tester.pumpAndSettle();
    }
  });
}
