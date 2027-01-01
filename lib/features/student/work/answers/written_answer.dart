import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'answer_field.dart';
import 'answer_logic.dart';

/// A written answer. Essays show the word count against the teacher's range.
class WrittenAnswer extends StatefulWidget {
  const WrittenAnswer({super.key, required this.question, required this.response, required this.onChanged, this.readOnly = false, this.compact = false});

  final StudentQuestion question;
  final Json? response;
  final ValueChanged<Json> onChanged;
  final bool readOnly;

  /// A shorter box (group parts, the Doodle page).
  final bool compact;

  @override
  State<WrittenAnswer> createState() => _WrittenAnswerState();
}

class _WrittenAnswerState extends State<WrittenAnswer> {
  late final TextEditingController _text;
  String _sent = '';

  String get _stored => AnswerResponse(widget.response ?? const {}).text ?? '';

  @override
  void initState() {
    super.initState();
    _sent = _stored;
    _text = TextEditingController(text: _sent);
  }

  @override
  void didUpdateWidget(covariant WrittenAnswer old) {
    super.didUpdateWidget(old);
    if (_stored != _sent) {
      _sent = _stored;
      syncController(_text, _sent);
    }
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.answers.written;
    final range = widget.question.expectedWords;
    final hasRange = range != null && (range.min > 0 || range.max > 0);
    final essay = widget.question.preset == Preset.essay || hasRange;
    final words = wordCount(_text.text);
    final under = hasRange && range.min > 0 && words < range.min;
    final over = hasRange && range.max > 0 && words > range.max;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnswerField(
          controller: _text,
          label: l.label,
          hint: widget.compact ? l.hintCompact : l.hint,
          minLines: essay ? 10 : (widget.compact ? 3 : 6),
          maxLines: null,
          radius: 16,
          readOnly: widget.readOnly,
          onChanged: (v) {
            setState(() {});
            _sent = v;
            widget.onChanged({'text': v});
          },
        ),
        if (essay) ...[
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Text(wordCountLabel(words, range), style: TkType.mono(fontSize: 13, color: words > 0 && !under && !over ? tk.mintInk : tk.inkMuted)),
          ),
        ],
      ],
    );
  }
}
