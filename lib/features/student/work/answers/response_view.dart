import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'answer_logic.dart';

/// A handed-in answer, read only, in a paper-sunk well: the option picked, the value, the text, the
/// blanks filled in, the matches or the order, and any working photos.
class ResponseView extends StatelessWidget {
  const ResponseView({super.key, required this.question, required this.response, this.uploads = const {}});

  final StudentQuestion question;
  final Json? response;

  /// Known uploads, for photo names.
  final Map<int, Upload> uploads;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final q = question;
    final answered = isAnswered(q, response);
    final r = AnswerResponse(response ?? const {});
    final mono = TkType.mono(fontSize: 14.5, color: tk.ink).copyWith(height: 22 / 14.5);
    final sans = TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 1.5);

    String option(int index) {
      final pos = q.options.indexWhere((o) => o.index == index);
      return pos < 0 ? '–' : '${optionLetter(pos)}. ${q.options[pos].text}';
    }

    String item(int index) => q.items.where((i) => i.index == index).map((i) => i.text).firstOrNull ?? '–';

    final Widget body;
    if (!answered) {
      body = Text(context.t.student.work.answers.response.none, style: sans.copyWith(color: tk.inkMuted));
    } else {
      body = switch (q.type) {
        QuestionType.mcq => Text(option(r.choice!), style: mono),
        QuestionType.msq => Text(r.choices.map(option).join('\n'), style: mono),
        QuestionType.nat => Text(r.value ?? '', style: mono),
        QuestionType.subjective => Text((r.text ?? '').trim(), style: sans),
        QuestionType.fillBlank => Text.rich(
          TextSpan(
            style: sans,
            children: [
              for (final p in blankPieces(q.text))
                if (!p.isBlank)
                  TextSpan(text: p.text)
                else
                  TextSpan(
                    text: ' ${(r.blanks[p.blankId] ?? '').trim().isEmpty ? '____' : r.blanks[p.blankId]!.trim()} ', // i18n-ignore: the student's own answer
                    style: TkType.mono(fontSize: 14.5, color: tk.actionInk).copyWith(backgroundColor: tk.actionSoft),
                  ),
            ],
          ),
        ),
        QuestionType.match => Text(
          [
            for (var i = 0; i < q.left.length; i++)
              '${rowLetter(i)}  ${q.left[i]} → ${r.pairs.where((p) => p.left == i).map((p) => '${rightLabel(q, p.right)} ${q.right.where((x) => x.index == p.right).map((x) => x.text).firstOrNull ?? ''}').join(', ')}', // i18n-ignore: the student's own answer
          ].join('\n'),
          style: mono,
        ),
        QuestionType.ordering => Text([for (var p = 0; p < r.order.length; p++) '${p + 1}. ${item(r.order[p])}'].join('\n'), style: mono),
      };
    }
    final photos = r.attachments;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
          child: body,
        ),
        if (photos.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              for (final id in photos)
                TkPill(icon: LucideIcons.paperclip, label: uploads[id]?.name.isNotEmpty == true ? uploads[id]!.name : context.t.student.work.answers.working.photo),
            ],
          ),
        ],
      ],
    );
  }
}
