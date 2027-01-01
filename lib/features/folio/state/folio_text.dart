// The words the Folio screen builds in code, in the language showing now: a due date, marks, the
// question type and difficulty on a result card. Call them while drawing.

import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/tk_format.dart' show tkDate, tkTime;

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// "Due tomorrow, 17:00", "Due Thu, 27 Nov", "Closed yesterday". Never says "overdue".
String folioDue(DateTime? d, {DateTime? now}) {
  final f = t.folio.format.due;
  if (d == null) return f.none;
  final diff = _day(d).difference(_day(now ?? DateTime.now())).inDays;
  if (diff == 0) return f.todayAt(time: tkTime(d));
  if (diff == 1) return f.tomorrowAt(time: tkTime(d));
  if (diff == -1) return f.closedYesterday;
  return diff < 0 ? f.closed(date: tkDate(d)) : f.on(date: tkDate(d));
}

/// "1 mark", "3 marks", "1.5 marks".
String folioMarks(num v) => t.folio.card.marks(n: v, value: v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1));

/// A question type from its wire value (`mcq`, `fill_blank`…); anything unknown reads as written.
String folioTypeLabel(String wire) {
  final l = t.folio.card.types;
  return switch (wire) {
    'mcq' => l.mcq,
    'msq' => l.msq,
    'nat' => l.nat,
    'fill_blank' => l.fillBlank,
    'match' => l.match,
    'ordering' => l.ordering,
    'group' => l.group,
    _ => l.subjective,
  };
}

/// "Easy", "Medium", "Hard" from the wire value; anything else reads as hard, as the badge colours it.
String folioDifficultyLabel(String wire) {
  final l = t.folio.card.difficulty;
  return switch (wire.toLowerCase()) {
    'easy' => l.easy,
    'medium' => l.medium,
    _ => l.hard,
  };
}
