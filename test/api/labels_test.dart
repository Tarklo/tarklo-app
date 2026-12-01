import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/repositories/dio_helpers.dart';

import '../ui/language_setup.dart';
import 'client_test.dart' show fakeDio;

/// The text on the API's enums (`.label`) and the client's error messages, in every language.
/// English is exactly what it always was; the others read from the common and errors files of each language in lib/i18n.
void main() {
  useLanguages();

  const english = {
    'mcq': 'MCQ',
    'msq': 'MSQ',
    'nat': 'Numerical',
    'subjective': 'Written',
    'fill_blank': 'Fill in the blanks',
    'match': 'Match the following',
    'ordering': 'Put in order',
  };

  group('English labels are unchanged', () {
    setUp(() => speak(AppLocale.en));

    test('question types, groups, difficulty and presets', () {
      for (final type in QuestionType.values) {
        expect(type.label, english[type.wire], reason: type.wire);
      }
      expect(ItemType.group.label, 'Question group');
      expect([for (final d in Difficulty.values) d.label], ['Easy', 'Medium', 'Hard', '']);
      expect([for (final p in Preset.values) p.label], ['', 'True or false', 'Assertion and reason', 'Essay']);
    });

    test('assignments, attendance and doubts', () {
      expect([for (final k in AssignmentKind.values) k.label], ['Practice', 'Worksheet', 'Test', 'Quiz', 'Practice set']);
      expect([for (final s in AttendanceStatus.values) s.label], ['Present', 'Late', 'Absent']);
      expect([for (final k in DoubtKind.values) k.label], ['Doubt', 'More time', 'Mark query']);
    });

    test('a failed answer without a message says Request failed', () {
      final response = Response<Object?>(requestOptions: RequestOptions(), statusCode: 400, data: 'nope');
      expect(() => requireSuccess(response), throwsA(isA<ApiException>().having((e) => e.message, 'message', 'Request failed')));
      expect(() => requireSuccess(response, fallback: 'Failed to sign in.'), throwsA(isA<ApiException>().having((e) => e.message, 'message', 'Failed to sign in.')));
      // The server's own words come first.
      final said = Response<Object?>(requestOptions: RequestOptions(), statusCode: 409, data: {'error': 'Already handed in'});
      expect(() => requireSuccess(said), throwsA(isA<ApiException>().having((e) => e.message, 'message', 'Already handed in')));
    });

    test('the client messages', () {
      expect(offlineMessage, "Couldn't reach Tarklo. Check your connection and try again.");
      expect(serverErrorMessage, 'Tarklo ran into a problem. Please try again in a moment.');
      expect(requestFailedMessage, 'Something went wrong. Please try again.');
    });
  });

  for (final lang in AppLocale.values.where((l) => l != AppLocale.en)) {
    group('in ${lang.english}', () {
      setUp(() => speak(lang));

      test('every label is in the language and none shows a placeholder', () {
        final labels = <String>[
          for (final type in QuestionType.values) type.label,
          ItemType.group.label,
          for (final d in Difficulty.values)
            if (d != Difficulty.none) d.label,
          for (final p in Preset.values)
            if (p != Preset.none) p.label,
          for (final k in AssignmentKind.values) k.label,
          for (final s in AttendanceStatus.values) s.label,
          for (final k in DoubtKind.values) k.label,
        ];
        for (final label in labels) {
          expect(label, isNotEmpty);
          expect(label, isNot(contains('{')), reason: label);
        }
        // The ones that are plain words differ from English.
        expect(QuestionType.fillBlank.label, isNot('Fill in the blanks'));
        expect(Difficulty.hard.label, isNot('Hard'));
        expect(AttendanceStatus.absent.label, isNot('Absent'));
        expect(DoubtKind.markQuery.label, isNot('Mark query'));
        // The unset ones stay empty in every language.
        expect(Difficulty.none.label, isEmpty);
        expect(Preset.none.label, isEmpty);
      });

      test('it reads the language showing now, so a change of language reaches an enum', () {
        final here = QuestionType.nat.label;
        speak(AppLocale.en);
        expect(QuestionType.nat.label, 'Numerical');
        speak(lang);
        expect(QuestionType.nat.label, here);
      });

      test('a failed answer without a message, and the sign-in errors, are in the language', () {
        final response = Response<Object?>(requestOptions: RequestOptions(), statusCode: 400, data: 'nope');
        expect(() => requireSuccess(response), throwsA(isA<ApiException>().having((e) => e.message, 'message', lang.strings.errors.api.requestFailed)));
        final auth = lang.strings.errors.auth;
        for (final line in [
          auth.register,
          auth.signIn,
          auth.google,
          auth.googleToken,
          auth.weakPassword,
          auth.emailInUse,
          auth.wrongPassword,
          auth.tooManyRequests,
          auth.unknown,
          auth.signOutFailed,
        ]) {
          expect(line, isNotEmpty);
          expect(line, isNot(contains('{')));
        }
        expect(auth.signIn, isNot('Failed to sign in.'));
      });

      test('a failed request says so in the language', () async {
        final dio = fakeDio((options) async => throw DioException.connectionError(requestOptions: options, reason: 'refused'));
        await expectLater(
          ClassesApi(dio: dio).listClasses(),
          throwsA(isA<ApiException>().having((e) => e.message, 'message', lang.strings.errors.api.offline).having((e) => e.message, 'not English', isNot(contains('Tarklo ran')))),
        );
        expect(serverErrorMessage, lang.strings.errors.api.server);
        expect(requestFailedMessage, lang.strings.errors.api.failed);
        expect(offlineMessage, isNot("Couldn't reach Tarklo. Check your connection and try again."));
      });
    });
  }
}
