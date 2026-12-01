import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

bool get available => (web.window as JSObject).has('speechSynthesis'); // i18n-ignore

bool speak(String text, {required String lang, void Function()? onDone}) {
  if (!available || text.trim().isEmpty) return false;
  final synth = web.window.speechSynthesis;
  synth.cancel();
  final u = web.SpeechSynthesisUtterance(text)
    ..lang = lang
    ..rate = 1;
  if (onDone != null) {
    u.onend = ((web.Event _) => onDone()).toJS;
    u.onerror = ((web.Event _) => onDone()).toJS;
  }
  synth.speak(u);
  return true;
}

void stop() {
  if (available) web.window.speechSynthesis.cancel();
}
