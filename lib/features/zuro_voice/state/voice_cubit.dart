import 'package:flutter_bloc/flutter_bloc.dart';

/// The languages Zuro answers in (the teacher can speak any of them).
enum VoiceLanguage {
  hindi('Hindi', 'हिन्दी', 'Hindi'),
  hinglish('Hinglish', 'Hinglish', 'Mixed'),
  english('English', 'English', null),
  tamil('Tamil', 'தமிழ்', 'Tamil');

  const VoiceLanguage(this.label, this.native, this.note);

  /// Shown on the menu button.
  final String label;

  /// The menu row, in its own script.
  final String native;

  /// Beside the row.
  final String? note;
}

/// One "Try saying" line: what the teacher might say, and what Zuro will do with it once voice is
/// connected. These explain the screen; they are never played back as a conversation.
class VoiceExample {
  const VoiceExample({required this.key, required this.phrase, required this.english, required this.changes, required this.what});

  final String key;
  final String phrase;
  final String english;

  /// True when it changes something (and so gets a read-back card); false for read-only questions.
  final bool changes;
  final String what;

  static const all = [
    VoiceExample(
      key: 'test',
      phrase: 'Kal ke liye electricity ka test bana do',
      english: 'Make an electricity test for tomorrow',
      changes: true,
      what:
          'Zuro picks questions from your banks, sets the due date and reads the test back: class, questions, marks, due date and who is told. It is released only when you say “haan”.',
    ),
    VoiceExample(
      key: 'attendance',
      phrase: 'Attendance le lo, sab present hain',
      english: 'Take attendance, everyone is here',
      changes: true,
      what: 'Zuro matches the names to your class list, reads back who is present and absent, and saves it only when you say “haan”.',
    ),
    VoiceExample(
      key: 'remind',
      phrase: 'Jinhone submit nahi kiya, reminder bhej do',
      english: 'Remind everyone who hasn’t handed in',
      changes: true,
      what: 'Zuro finds who hasn’t handed in the latest assignment, reads back the names and the message, and sends it only when you say “haan”.',
    ),
    VoiceExample(
      key: 'report',
      phrase: 'Meri class ka kya haal hai?',
      english: 'How is my class doing?',
      changes: false,
      what: 'Read only. Zuro speaks the averages, the weakest chapter and missed work from Reports. Nothing changes, so there is nothing to confirm.',
    ),
    VoiceExample(
      key: 'doubts',
      phrase: 'Log kahan atak rahe hain?',
      english: 'Where are students getting stuck?',
      changes: false,
      what: 'Read only. Zuro speaks back where students are stuck, from Doubts, with a button to open them.',
    ),
  ];

  static VoiceExample? byKey(String? key) {
    for (final e in all) {
      if (e.key == key) return e;
    }
    return null;
  }
}

class VoiceState {
  const VoiceState({this.language = VoiceLanguage.hinglish, this.example, this.micTried = false});

  final VoiceLanguage language;

  /// The "Try saying" line the teacher picked, explained in the transcript area.
  final String? example;

  /// The teacher pressed the mic; voice needs the Zuro service, so Zuro waits and says so.
  final bool micTried;

  VoiceState copyWith({VoiceLanguage? language, String? Function()? example, bool? micTried}) =>
      VoiceState(language: language ?? this.language, example: example == null ? this.example : example(), micTried: micTried ?? this.micTried);
}

/// Talk to Zuro. Voice needs the Zuro service, which isn't connected yet: the screen shows how a
/// conversation will work and says so plainly when the mic is pressed. No demo, no made-up turns.
class VoiceCubit extends Cubit<VoiceState> {
  VoiceCubit() : super(const VoiceState());

  void chooseLanguage(VoiceLanguage l) => emit(state.copyWith(language: l));

  /// Picks a "Try saying" line, or puts it away when picked again.
  void pickExample(String key) => emit(state.copyWith(example: () => state.example == key ? null : key));

  void pressMic() => emit(state.copyWith(micTried: true));

  void dismissMic() => emit(state.copyWith(micTried: false));
}
