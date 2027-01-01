import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/profile/profile_fields.dart';
import 'package:tarklo/features/student/profile/state/profile_cubit.dart';

import 'profile_fakes.dart';

void main() {
  group('fields', () {
    const s = UserSettings(
      firstName: 'Aarav',
      notifications: NotificationSettings(marks: false, quietFrom: '22:00'),
    );

    test('each field sends only itself, with nested groups whole', () {
      expect(ProfileField.firstName.patchFrom(s).toJson(), {'firstName': 'Aarav'});
      expect(ProfileField.marks.patchFrom(s).toJson()['notifications'], containsPair('marks', false));
      expect(ProfileField.marks.patchFrom(s).toJson()['notifications'], containsPair('quietFrom', '22:00'));
      expect(ProfileField.weeklySummary.patchFrom(s).toJson(), {
        'family': {'weeklySummary': false},
      });
      expect(ProfileField.doodleSpeed.patchFrom(s.copyWith(doodleSpeed: DoodleSpeed.fast)).toJson(), {'doodleSpeed': 'fast'});
    });

    test('a rollback copies just one field', () {
      final now = s.copyWith(firstName: 'Kabir', notifications: s.notifications.copyWith(marks: true, newHomework: false));
      final back = ProfileField.marks.copy(s, now);
      expect(back.notifications.marks, isFalse);
      expect(back.notifications.newHomework, isFalse);
      expect(back.firstName, 'Kabir');
    });

    test('validation explains what to fix', () {
      expect(validateFirstName('  '), isNotNull);
      expect(validateFirstName('Aarav'), isNull);
      expect(validatePhone(''), isNull);
      expect(validatePhone('+91 98765 43210'), isNull);
      expect(validatePhone('98abc'), isNotNull);
      expect(validatePhone('123'), contains('short'));
      expect(validateClassmateName(''), isNotNull);
      expect(suggestedClassmateName('Aarav', 'shah'), 'Aarav S.');
      expect(initialsOf('Aarav', 'Shah'), 'AS');
    });

    test('8 languages in their own script, stored by code', () {
      expect(studentLanguages.map((l) => l.code), ['en', 'hi', 'mr', 'ta', 'te', 'bn', 'gu', 'kn']);
      expect(studentLanguages.map((l) => l.native), ['English', 'हिन्दी', 'मराठी', 'தமிழ்', 'తెలుగు', 'বাংলা', 'ગુજરાતી', 'ಕನ್ನಡ']);
      expect(languageFor('TA').english, 'Tamil');
      expect(languageFor('').code, 'en');
    });

    test('choices keep a stored value that is not in the list', () {
      expect(boardChoices('MP Board'), contains('MP Board'));
      expect(quietFromChoices('21:30').first, '19:00');
      expect(quietFromChoices('18:15'), contains('18:15'));
      expect(quietToChoices('07:00').last, '09:00');
      expect(exportFileName(DateTime(2026, 3, 4)), 'tarklo-my-data-2026-03-04.json');
      expect(ProfileSection.fromId('family'), ProfileSection.family);
      expect(ProfileSection.fromId('nope'), isNull);
    });
  });

  group('cubit', () {
    late FakeServer server;
    ProfileCubit cubitFor(Map<String, Handler> routes, {SaveFileFake? saver}) {
      server = FakeServer(routes);
      return ProfileCubit(api: apiFor(server), saveFile: saver?.call, savedFor: const Duration(hours: 1));
    }

    test('start loads settings and guardians', () async {
      final cubit = cubitFor(profileRoutes());
      await cubit.start();
      expect(cubit.state.load, ProfileLoad.ready);
      expect(cubit.state.settings.firstName, 'Aarav');
      expect(cubit.state.guardians.single.linked, isTrue);
      await cubit.close();
    });

    test('a save shows at once, then Saved; a failure rolls back only that field', () async {
      final routes = profileRoutes();
      final cubit = cubitFor(routes);
      await cubit.start();
      final saving = cubit.save(ProfileField.language, cubit.state.settings.copyWith(language: 'ta'));
      expect(cubit.state.settings.language, 'ta');
      expect(cubit.state.saveOf(ProfileField.language).status, SaveStatus.saving);
      await saving;
      expect(cubit.state.saveOf(ProfileField.language).status, SaveStatus.saved);
      expect(jsonEncode(server.requests.last.data), '{"language":"ta"}');

      final gate = Completer<Object?>();
      routes['PUT /me/settings'] = (o) => o.data is Map && (o.data as Map).containsKey('englishLines') ? gate.future : applyPatch(settingsJson(), o);
      final failing = cubit.save(ProfileField.englishLines, cubit.state.settings.copyWith(englishLines: false));
      await cubit.save(ProfileField.board, cubit.state.settings.copyWith(board: 'ICSE'));
      expect(cubit.state.settings.englishLines, isFalse, reason: 'still saving, so it keeps what the student set');
      gate.complete(serverError());
      await failing;
      expect(cubit.state.settings.englishLines, isTrue);
      expect(cubit.state.settings.board, 'ICSE');
      expect(cubit.state.saveOf(ProfileField.englishLines).error, ProfileCubit.saveErrorText);
      cubit.clearError(ProfileField.englishLines);
      expect(cubit.state.saveOf(ProfileField.englishLines).status, SaveStatus.idle);
      await cubit.close();
    });

    test('a failed load says so', () async {
      final cubit = cubitFor(profileRoutes()..['GET /me/settings'] = (_) => serverError());
      await cubit.start();
      expect(cubit.state.load, ProfileLoad.failed);
      expect(cubit.state.error, ProfileCubit.loadErrorText);
      await cubit.close();
    });

    test('adding a guardian returns their code; removing takes them off', () async {
      final cubit = cubitFor(profileRoutes());
      await cubit.start();
      final g = await cubit.addGuardian(name: ' Sunita Shah ', relation: 'Mother', contact: '+91 90000 00001');
      expect(g!.code, 'H7K2PZ');
      expect(server.requests.last.data, {'name': 'Sunita Shah', 'relation': 'Mother', 'contact': '+91 90000 00001'});
      expect(cubit.state.guardians.length, 2);
      expect(await cubit.removeGuardian(1), isTrue);
      expect(cubit.state.guardians.map((g) => g.name), ['Sunita Shah']);
      expect(await cubit.removeGuardian(99), isFalse);
      expect(cubit.state.removeErrors[99], isNotNull);
      await cubit.close();
    });

    test('Download my data saves the export as a JSON file', () async {
      final saver = SaveFileFake();
      final cubit = cubitFor(profileRoutes(), saver: saver);
      await cubit.start();
      await cubit.exportData();
      expect(saver.name, startsWith('tarklo-my-data-'));
      expect(saver.mime, 'application/json');
      expect(jsonDecode(utf8.decode(saver.bytes!)), {
        'profile': {'firstName': 'Aarav'},
      });
      expect(cubit.state.exportDone, isTrue);
      expect(cubit.state.exportedTo, 'Downloads');
      await cubit.close();
    });

    test('a failed export stays inline', () async {
      final cubit = cubitFor(profileRoutes()..['GET /me/export'] = (_) => serverError(), saver: SaveFileFake());
      await cubit.start();
      await cubit.exportData();
      expect(cubit.state.exportError, ProfileCubit.exportErrorText);
      expect(cubit.state.exporting, isFalse);
      await cubit.close();
    });
  });
}

class SaveFileFake {
  List<int>? bytes;
  String? name, mime;

  Future<String> call(List<int> b, String n, String m) async {
    bytes = b;
    name = n;
    mime = m;
    return 'Downloads';
  }
}
