import 'speech_stub.dart' if (dart.library.js_interop) 'speech_web.dart' as platform;

/// Reads text aloud with the device's own voice (the browser's speech synthesis on the web).
/// Used for "Hear it" on Folio's reads; nothing leaves the device.
abstract final class Speech {
  /// Whether this device can read aloud.
  static bool get available => platform.available;

  /// Starts reading [text] in [lang] (a BCP 47 tag such as `en-IN`), stopping anything already
  /// being read. [onDone] runs when it finishes or is stopped. Returns false when it can't speak.
  static bool speak(String text, {String lang = 'en-IN', void Function()? onDone}) => platform.speak(text, lang: lang, onDone: onDone); // i18n-ignore

  static void stop() => platform.stop();
}
