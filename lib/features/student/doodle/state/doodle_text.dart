// The words the Doodle screens build in code that the shared helpers in lib/ui don't: counts of
// questions. They read the language showing now, so call them while drawing.

import 'package:tarklo/i18n/app_locale.dart';

/// "1 question" / "4 questions".
String doodleQuestions(int n) => t.student.doodle.format.questions(n: n);
