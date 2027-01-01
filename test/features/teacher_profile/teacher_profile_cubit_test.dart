import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/profile/state/profile_cubit.dart' show SaveStatus;
import 'package:tarklo/features/teacher_profile/state/teacher_profile_cubit.dart';
import 'package:tarklo/features/teacher_profile/teacher_profile_fields.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'fakes.dart';

TeacherProfileCubit _cubit(FakeServer server, {List<String> subjects = const ['Physics'], Future<void> Function(String)? link, List<List<int>>? saved}) => TeacherProfileCubit(
  api: apiFor(server),
  userId: 't1',
  subjects: subjects,
  savedFor: const Duration(milliseconds: 5),
  clock: () => DateTime(2026, 12, 2),
  saveFile: (bytes, name, mime) async {
    saved?.add(bytes);
    return name;
  },
  sendPasswordLinkTo: link,
);

void main() {
  setUp(() => LocaleSettings.setLocaleSync(AppLocale.en));

  group('fields', () {
    const s = UserSettings(firstName: 'Meera');

    test('each field sends only itself', () {
      expect(TeacherField.firstName.patchFrom(s).toJson(), {'firstName': 'Meera'});
      expect(TeacherField.displayName.patchFrom(s.copyWith(teacher: const TeacherSettings(displayName: 'Ms Iyer'))).toJson(), {
        'teacher': {'displayName': 'Ms Iyer'},
      });
      expect(
        TeacherField.folioVoiceSpeed
            .patchFrom(
              s.copyWith(
                teacher: const TeacherSettings(folio: TeacherFolioSettings(voiceSpeed: FolioVoiceSpeed.faster)),
              ),
            )
            .toJson(),
        {
          'teacher': {
            'folio': {'voiceSpeed': 'faster'},
          },
        },
      );
      expect(TeacherField.lateWork.patchFrom(s.copyWith(teacher: const TeacherSettings(lateWork: LateWork.untilClosed))).toJson(), {
        'teacher': {'lateWork': 'until_closed'},
      });
    });

    test('one notification cell sends only its own route', () {
      final withRoute = s.copyWith(
        teacher: const TeacherSettings(notifications: TeacherNotifications(channels: {'doubtsDigest': NotificationRoute(app: true, email: false)})),
      );
      expect(TeacherField.channel(TeacherEvent.doubtsDigest, email: true).patchFrom(withRoute).toJson(), {
        'teacher': {
          'notifications': {
            'channels': {
              'doubtsDigest': {'email': false},
            },
          },
        },
      });
    });

    test('a rollback copies just one field', () {
      final confirmed = s.copyWith(teacher: const TeacherSettings(bio: 'old'));
      final now = s.copyWith(
        firstName: 'Kabir',
        teacher: const TeacherSettings(bio: 'new', roundMarks: RoundMarks.half),
      );
      final back = TeacherField.bio.copy(confirmed, now);
      expect(back.teacher.bio, 'old');
      expect(back.teacher.roundMarks, RoundMarks.half);
      expect(back.firstName, 'Kabir');
    });

    test('a rolled back channel keeps the other route of the same event', () {
      final confirmed = s.copyWith(
        teacher: const TeacherSettings(notifications: TeacherNotifications(channels: {'urgentDoubts': NotificationRoute(app: true, email: false)})),
      );
      final now = s.copyWith(
        teacher: const TeacherSettings(notifications: TeacherNotifications(channels: {'urgentDoubts': NotificationRoute(app: false, email: true)})),
      );
      final back = TeacherField.channel(TeacherEvent.urgentDoubts, email: false).copy(confirmed, now);
      expect(back.teacher.notifications.routeOf(TeacherEvent.urgentDoubts), const NotificationRoute(app: true, email: true));
    });

    test('validation explains what to fix, in the language showing', () {
      final t = AppLocale.en.strings;
      expect(validateFirstName(t, '  '), 'Add your first name.');
      expect(validateFirstName(t, 'Meera'), isNull);
      expect(validatePhone(t, ''), isNull);
      expect(validatePhone(t, '+91 98765 43210'), isNull);
      expect(validatePhone(t, '98abc'), isNotNull);
      expect(validatePhone(t, '123'), isNotNull);
      expect(validateBio(t, 'x' * 281), 'Keep it under 280 characters.');
      expect(validateFirstName(AppLocale.hi.strings, ''), 'अपना पहला नाम डालें।');
    });

    test('name suggestions come from the first and last name and skip what has no name to fill', () {
      final t = AppLocale.en.strings;
      expect(nameSuggestions(t, 'Meera', 'Iyer'), ['Meera Iyer', 'Meera', 'Ms Iyer', 'Mr Iyer', 'Meera ma’am', 'Meera sir']);
      expect(nameSuggestions(t, 'Meera', ''), ['Meera', 'Meera ma’am', 'Meera sir']);
      expect(nameSuggestions(t, '', ''), isEmpty);
    });

    test('five languages; Hinglish keeps the app in English', () {
      expect(teacherLanguages.map((l) => l.code), ['en', 'hi', 'hinglish', 'ta', 'mr']);
      expect(teacherLanguageFor('hinglish').locale, AppLocale.en);
      expect(teacherLanguageFor('mr').locale, AppLocale.mr);
      expect(teacherLanguageFor('zz').code, 'en');
      expect(teacherBoardChoices('Karnataka'), [...teacherBoards, 'Karnataka']);
    });
  });

  group('loading', () {
    test('reads the settings, teacher part included', () async {
      final c = _cubit(FakeServer(teacherRoutes()));
      await c.start();
      expect(c.state.load, TeacherProfileLoad.ready);
      expect(c.state.settings.teacher.bio, 'Physics, Classes 9 and 10.');
      expect(c.state.settings.teacher.folio.draftMarks, isTrue);
      expect(c.state.settings.teacher.notifications.routeOf(TeacherEvent.weeklySummary), const NotificationRoute(app: false, email: true));
      expect(c.state.settings.teacher.notifications.digestTime, '17:00');
      await c.close();
    });

    test('a failed load says so and can be retried', () async {
      var fail = true;
      final server = FakeServer({...teacherRoutes(), 'GET /me/settings': (o) => fail ? serverError() : teacherSettingsJson()});
      final c = _cubit(server);
      await c.start();
      expect(c.state.load, TeacherProfileLoad.failed);
      expect(c.state.error, AppLocale.en.strings.teacherProfile.page.loadError);
      fail = false;
      await c.start();
      expect(c.state.load, TeacherProfileLoad.ready);
      await c.close();
    });
  });

  group('saving', () {
    test('shows the change at once, sends only that field, then says Saved', () async {
      final server = FakeServer(teacherRoutes());
      final c = _cubit(server);
      await c.start();
      final statuses = <SaveStatus>[];
      c.stream.listen((s) => statuses.add(s.saveOf(TeacherField.displayName).status));
      final next = c.state.settings.copyWith(teacher: c.state.settings.teacher.copyWith(displayName: 'Ms Iyer'));
      final done = c.save(TeacherField.displayName, next);
      expect(c.state.settings.teacher.displayName, 'Ms Iyer');
      expect(c.state.saveOf(TeacherField.displayName).status, SaveStatus.saving);
      await done;
      expect(c.state.saveOf(TeacherField.displayName).status, SaveStatus.saved);
      expect(server.settingsPuts.single, {
        'teacher': {'displayName': 'Ms Iyer'},
      });
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(c.state.saveOf(TeacherField.displayName).status, SaveStatus.idle);
      await c.close();
    });

    test('a failed save rolls back just that field and shows the error', () async {
      final server = FakeServer(teacherRoutes(onPut: (o) => serverError()));
      final c = _cubit(server);
      await c.start();
      await c.save(TeacherField.roundMarks, c.state.settings.copyWith(teacher: c.state.settings.teacher.copyWith(roundMarks: RoundMarks.half)));
      expect(c.state.settings.teacher.roundMarks, RoundMarks.whole);
      expect(c.state.saveOf(TeacherField.roundMarks).status, SaveStatus.failed);
      expect(c.state.saveOf(TeacherField.roundMarks).error, AppLocale.en.strings.teacherProfile.page.saveError);
      c.clearError(TeacherField.roundMarks);
      expect(c.state.saveOf(TeacherField.roundMarks).status, SaveStatus.idle);
      await c.close();
    });

    test('two cells of the notifications table saving together both stay', () async {
      final gate = Completer<void>();
      var first = true;
      final server = FakeServer(
        teacherRoutes(
          onPut: (o) async {
            if (first) {
              first = false;
              await gate.future;
            }
            return null;
          },
        ),
      );
      final c = _cubit(server);
      await c.start();
      TeacherSettings teacher() => c.state.settings.teacher;
      UserSettings withRoute(TeacherEvent e, NotificationRoute r) => c.state.settings.copyWith(
        teacher: teacher().copyWith(notifications: teacher().notifications.copyWith(channels: {...teacher().notifications.channels, e.id: r})),
      );
      final a = c.save(TeacherField.channel(TeacherEvent.homeworkHandedIn, email: true), withRoute(TeacherEvent.homeworkHandedIn, const NotificationRoute(app: true, email: true)));
      final b = c.save(TeacherField.channel(TeacherEvent.productNews, email: false), withRoute(TeacherEvent.productNews, const NotificationRoute(app: true, email: false)));
      await b;
      gate.complete();
      await a;
      expect(teacher().notifications.routeOf(TeacherEvent.homeworkHandedIn).email, isTrue);
      expect(teacher().notifications.routeOf(TeacherEvent.productNews).app, isTrue);
      expect(server.settingsPuts.map((p) => (p['teacher']! as Map)['notifications']), [
        {
          'channels': {
            'homeworkHandedIn': {'email': true},
          },
        },
        {
          'channels': {
            'productNews': {'app': true},
          },
        },
      ]);
      await c.close();
    });
  });

  group('subjects', () {
    test('adding one saves the whole list on the teacher profile and shows the server list', () async {
      final server = FakeServer(teacherRoutes());
      final c = _cubit(server);
      await c.addSubject(' Chemistry (Class 10) ');
      expect(server.requests.single.path, '/users/t1/teacher-profile');
      expect(server.requests.single.data, {
        'subjects': ['Physics', 'Chemistry (Class 10)'],
      });
      expect(c.state.subjects, ['Physics', 'Chemistry (Class 10)']);
      expect(c.state.subjectsSave.status, SaveStatus.saved);
      await c.close();
    });

    test('a blank or repeated subject is ignored; removing one saves the rest', () async {
      final server = FakeServer(teacherRoutes());
      final c = _cubit(server, subjects: ['Physics', 'Maths']);
      await c.addSubject('  ');
      await c.addSubject('physics');
      expect(server.requests, isEmpty);
      await c.removeSubject(0);
      expect(c.state.subjects, ['Maths']);
      await c.close();
    });

    test('a failed save puts the list back', () async {
      final server = FakeServer(teacherRoutes(onSubjects: (o) => serverError()));
      final c = _cubit(server);
      await c.addSubject('Maths');
      expect(c.state.subjects, ['Physics']);
      expect(c.state.subjectsSave.status, SaveStatus.failed);
      await c.close();
    });
  });

  group('account and data', () {
    test('the password link goes to the teacher’s email', () async {
      final sent = <String>[];
      final c = _cubit(FakeServer(teacherRoutes()), link: (email) async => sent.add(email));
      await c.sendPasswordLink('meera@example.com');
      expect(sent, ['meera@example.com']);
      expect(c.state.passwordLink, PasswordLink.sent);
      await c.close();
    });

    test('a failed link says so', () async {
      final c = _cubit(FakeServer(teacherRoutes()), link: (email) async => throw StateError('no'));
      await c.sendPasswordLink('meera@example.com');
      expect(c.state.passwordLink, PasswordLink.failed);
      await c.close();
    });

    test('Download my data saves the export as a dated file', () async {
      final saved = <List<int>>[];
      final server = FakeServer(teacherRoutes());
      final c = _cubit(server, saved: saved);
      await c.exportData();
      expect(server.calls, ['GET /me/export']);
      expect(saved, hasLength(1));
      expect(c.state.exportDone, isTrue);
      await c.close();
    });
  });
}
