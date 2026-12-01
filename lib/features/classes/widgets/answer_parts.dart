// How a handed-in answer reads on the teacher's side, for every question type: blanks inline with
// the student's words, match rows and orderings against the key, the student's working as
// thumbnails and file chips, and a group's shared stimulus.

import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/answer_logic.dart';
import '../state/file_saver.dart';

TextStyle _body(TarkloColors tk, {Color? color}) => TkType.sans(fontSize: 14, color: color ?? tk.ink).copyWith(height: 22 / 14);

/// The student's answer to [question], drawn for its type.
class AnswerBody extends StatelessWidget {
  const AnswerBody({super.key, required this.question, required this.answer});

  final MarkingQuestion question;
  final MarkingAnswer answer;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marking.answer;
    final q = question;
    final response = answer.response;
    final raw = answer.rawResponse;
    final stored = AnswerResponse(raw);
    if (response.trim().isEmpty && stored.isEmpty) {
      return Text(q.type == QuestionType.subjective ? l.noAnswerWritten : l.noAnswer, style: _body(tk, color: tk.inkMuted));
    }
    // The stored response when the server sends it; the display text read back otherwise.
    return switch (q.type) {
      QuestionType.fillBlank => FillBlankAnswer(question: q, values: raw.containsKey('blanks') ? stored.blanks : parseBlankResponse(response)),
      QuestionType.match => MatchAnswer(question: q, pairs: raw.containsKey('pairs') ? stored.pairs : parseMatchResponse(response, q.left, q.right)),
      QuestionType.ordering => OrderingAnswer(question: q, order: raw.containsKey('order') ? stored.order : parseOrderResponse(response, q.items)),
      QuestionType.subjective => Text(response, style: _body(tk)),
      _ => Text(
        response,
        style: TkType.mono(fontSize: 13, color: tk.ink).copyWith(height: 20 / 13),
      ),
    };
  }
}

/// A right/wrong mark: a mint tick or a coral cross.
class RightMark extends StatelessWidget {
  const RightMark({super.key, required this.right, this.size = 14});

  final bool right;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Icon(
      right ? LucideIcons.check : LucideIcons.x,
      size: size,
      color: right ? tk.mintInk : tk.coralInk,
      semanticLabel: right ? context.t.classes.marking.answer.tickRight : context.t.classes.marking.answer.tickWrong,
    );
  }
}

/// The question's text with each blank holding the student's words, ticked or crossed.
class FillBlankAnswer extends StatelessWidget {
  const FillBlankAnswer({super.key, required this.question, required this.values});

  final MarkingQuestion question;
  final Map<int, String> values;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final blanks = {for (final b in question.blanks) b.id: b};
    final runs = blankRuns(question.text);
    final hasPlaceholders = runs.any((r) => r.isBlank);
    bool right(int id) => blanks[id] != null && blankCorrect(blanks[id]!, values[id] ?? '');
    final ids = hasPlaceholders
        ? [
            for (final r in runs)
              if (r.isBlank) r.blankId!,
          ]
        : (values.keys.toList()..sort());
    final wrong = [
      for (final id in ids)
        if (!right(id) && blanks[id] != null && blanks[id]!.accepted.isNotEmpty) id,
    ];
    final wrongKey = wrong.map((id) => '($id) ${blanks[id]!.accepted.join(' / ')}').join(' · '); // i18n-ignore
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasPlaceholders)
          Text.rich(
            TextSpan(
              children: [
                for (final r in runs)
                  if (r.isBlank)
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: _BlankChip(id: r.blankId!, value: values[r.blankId!] ?? '', right: right(r.blankId!)),
                    )
                  else
                    TextSpan(text: r.text),
              ],
            ),
            style: _body(tk).copyWith(height: 28 / 14),
          )
        else
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [for (final id in ids) _BlankChip(id: id, value: values[id] ?? '', right: right(id), numbered: true)],
          ),
        if (wrong.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            context.t.classes.marking.answer.keyLine(items: wrongKey),
            style: TkType.sans(fontSize: 13, color: tk.inkMuted),
          ),
        ],
      ],
    );
  }
}

class _BlankChip extends StatelessWidget {
  const _BlankChip({required this.id, required this.value, required this.right, this.numbered = false});

  final int id;
  final String value;
  final bool right;
  final bool numbered;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marking.answer;
    final empty = value.trim().isEmpty;
    final fg = right ? tk.mintInk : tk.coralInk;
    return Semantics(
      label: l.blank(id: id, answer: empty ? l.leftEmpty : value, verdict: right ? l.tickRight : l.tickWrong),
      child: ExcludeSemantics(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          padding: const EdgeInsets.fromLTRB(8, 1, 6, 1),
          decoration: BoxDecoration(color: right ? tk.mintSoft : tk.coralSoft, borderRadius: BorderRadius.circular(8)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (numbered) Text('($id) ', style: TkType.mono(fontSize: 12, color: fg)),
              Text(
                empty ? l.empty : value,
                style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: fg),
              ),
              const SizedBox(width: 4),
              RightMark(right: right, size: 13),
            ],
          ),
        ),
      ),
    );
  }
}

/// Each List I item with what the student matched it to, ticked against the key.
class MatchAnswer extends StatelessWidget {
  const MatchAnswer({super.key, required this.question, required this.pairs});

  final MarkingQuestion question;
  final List<MatchPair> pairs;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final q = question;
    String right(List<int> idx) => idx.map((i) => i >= 0 && i < q.right.length ? q.right[i] : '?').join(', ');
    final rows = matchRows(q.left.length, pairs, q.pairs);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final r in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: RightMark(right: r.correct),
                ),
                const SizedBox(width: 8),
                Expanded(flex: 5, child: Text(q.left[r.left], style: _body(tk))),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
                  child: Icon(LucideIcons.arrowRight, size: 14, color: tk.inkMuted),
                ),
                Expanded(
                  flex: 6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r.chosen.isEmpty ? context.t.classes.marking.answer.notMatched : right(r.chosen),
                        style: _body(tk, color: r.chosen.isEmpty ? tk.inkMuted : (r.correct ? tk.mintInk : tk.coralInk)).copyWith(fontWeight: FontWeight.w600),
                      ),
                      if (!r.correct && r.key.isNotEmpty)
                        Text(
                          context.t.classes.marking.answer.keyLine(items: right(r.key)),
                          style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// The student's sequence, each step ticked when it sits in its right place, then the key.
class OrderingAnswer extends StatelessWidget {
  const OrderingAnswer({super.key, required this.question, required this.order});

  final MarkingQuestion question;
  final List<int> order;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final items = question.items;
    final allRight = order.length == items.length && [for (var i = 0; i < order.length; i++) order[i] == i].every((x) => x);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < order.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  child: Text(
                    '${i + 1}.',
                    style: TkType.mono(fontSize: 13, color: tk.inkMuted).copyWith(height: 22 / 13),
                  ),
                ),
                Expanded(
                  child: Text(order[i] >= 0 && order[i] < items.length ? items[order[i]] : '?', style: _body(tk, color: order[i] == i ? tk.mintInk : tk.coralInk)),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: RightMark(right: order[i] == i),
                ),
              ],
            ),
          ),
        if (!allRight && items.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            context.t.classes.marking.answer.rightOrderLine(items: items.join(' → ')),
            style: TkType.sans(fontSize: 13, color: tk.inkMuted),
          ),
        ],
      ],
    );
  }
}

/// A group's title and shared stimulus, above one of its parts.
class GroupContext extends StatelessWidget {
  const GroupContext({super.key, required this.question});

  final MarkingQuestion question;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final q = question;
    if (q.groupId == null || (q.groupTitle.trim().isEmpty && q.stimulus.trim().isEmpty)) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(10),
        border: Border(left: BorderSide(color: tk.ruleStrong, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TkOverline(
            q.groupTitle.trim().isEmpty ? context.t.classes.marking.answer.shared : q.groupTitle.trim(),
            leading: Icon(TkQuestionTypes.icon('group'), size: 13, color: tk.inkMuted),
          ),
          if (q.stimulus.trim().isNotEmpty) ...[const SizedBox(height: 4), Text(q.stimulus.trim(), style: _body(tk, color: tk.inkMuted))],
        ],
      ),
    );
  }
}

/// The key for blanks, match and ordering questions, as the question card shows it.
class QuestionKey extends StatelessWidget {
  const QuestionKey({super.key, required this.question});

  final MarkingQuestion question;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final q = question;
    final muted = _body(tk, color: tk.inkMuted);
    final lines = switch (q.type) {
      QuestionType.fillBlank => [
        for (final b in q.blanks) '(${b.id}) ${b.accepted.join(' / ')}${b.kind == BlankKind.number && b.tolerance > 0 ? ' ± ${tkMarks(b.tolerance)}' : ''}', // i18n-ignore
      ],
      QuestionType.match => [
        for (final p in q.pairs)
          if (p.left >= 0 && p.left < q.left.length && p.right >= 0 && p.right < q.right.length) '${q.left[p.left]} → ${q.right[p.right]}',
      ],
      QuestionType.ordering => [for (var i = 0; i < q.items.length; i++) '${i + 1}. ${q.items[i]}'],
      _ => const <String>[],
    };
    if (lines.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        TkOverline(q.type == QuestionType.ordering ? context.t.classes.marking.answer.rightOrder : context.t.classes.marking.answer.key),
        const SizedBox(height: 4),
        for (final l in lines) Text(l, style: muted),
      ],
    );
  }
}

/// The student's working: photos as thumbnails, PDFs as chips that download, and a pill when
/// working was required and none came.
class WorkingStrip extends StatelessWidget {
  const WorkingStrip({super.key, required this.answer});

  final MarkingAnswer answer;

  @override
  Widget build(BuildContext context) {
    final a = answer;
    if (a.attachments.isEmpty && !a.workingMissing) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (a.attachments.isNotEmpty) ...[
            TkOverline(context.t.classes.marking.answer.working),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [for (final u in a.attachments) u.isImage ? UploadThumb(upload: u) : UploadChip(upload: u)],
            ),
          ],
          if (a.workingMissing) TkPill(label: context.t.classes.marking.answer.workingMissing, icon: LucideIcons.fileX, tone: TkTone.coral),
        ],
      ),
    );
  }
}

/// Upload bytes, kept for the session so thumbnails don't load twice.
final Map<int, Future<Uint8List>> _bytes = {};

Future<Uint8List> uploadBytes(UploadsApi uploads, int id) {
  if (_bytes.length > 80) _bytes.remove(_bytes.keys.first);
  return _bytes[id] ??= uploads.download(id).catchError((Object e) {
    _bytes.remove(id);
    throw e;
  });
}

/// A photo of the student's working (the file needs the session, so its bytes are fetched here).
/// Opens larger on tap.
class UploadThumb extends StatelessWidget {
  const UploadThumb({super.key, required this.upload, this.size = 88});

  final Upload upload;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final uploads = context.read<TarkloApi>().uploads;
    return FutureBuilder<Uint8List>(
      future: uploadBytes(uploads, upload.id),
      builder: (context, snap) {
        final Widget inner;
        if (snap.hasData) {
          inner = Image.memory(snap.data!, fit: BoxFit.cover, width: size, height: size, gaplessPlayback: true, errorBuilder: (_, _, _) => _broken(tk));
        } else if (snap.hasError) {
          inner = _broken(tk);
        } else {
          inner = Center(child: Icon(LucideIcons.loaderCircle, size: 18, color: tk.inkMuted));
        }
        return TkPressable(
          onTap: snap.hasData ? () => _show(context, snap.data!) : null,
          semanticLabel: context.t.classes.marking.answer.workingPhoto(name: upload.name),
          focusRadius: 10,
          builder: (context, s) => AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            width: size,
            height: size,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: tk.paperSunk,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: s.hovered ? tk.ruleStrong : tk.rule, width: 1.5),
            ),
            child: inner,
          ),
        );
      },
    );
  }

  Widget _broken(TarkloColors tk) => Center(child: Icon(LucideIcons.imageOff, size: 18, color: tk.inkMuted));

  void _show(BuildContext context, Uint8List bytes) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final tk = dialogContext.tk;
        return Dialog(
          backgroundColor: tk.paperRaised,
          insetPadding: const EdgeInsets.all(24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TkSize.radiusLg)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        upload.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                      ),
                    ),
                    TkIconButton(icon: LucideIcons.x, label: dialogContext.t.classes.marking.answer.close, onPressed: () => Navigator.of(dialogContext).pop()),
                  ],
                ),
                const SizedBox(height: 8),
                Flexible(
                  child: InteractiveViewer(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.memory(bytes, fit: BoxFit.contain),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// A PDF (or other file) of the student's working; downloads on tap.
class UploadChip extends StatefulWidget {
  const UploadChip({super.key, required this.upload});

  final Upload upload;

  @override
  State<UploadChip> createState() => _UploadChipState();
}

class _UploadChipState extends State<UploadChip> {
  bool _busy = false;

  Future<void> _download() async {
    final u = widget.upload;
    setState(() => _busy = true);
    try {
      final bytes = await uploadBytes(context.read<TarkloApi>().uploads, u.id);
      await saveBytesFile(u.name.isEmpty ? 'working-${u.id}.pdf' : u.name, bytes, mimeType: u.mimeType.isEmpty ? 'application/pdf' : u.mimeType); // i18n-ignore
      if (mounted) TkToast.show(context, context.t.classes.marking.answer.downloaded(name: u.name), icon: LucideIcons.download);
    } catch (_) {
      if (mounted) TkToast.show(context, context.t.classes.marking.answer.downloadFailed(name: u.name), icon: LucideIcons.circleAlert);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final u = widget.upload;
    final kb = u.sizeBytes >= 1024 * 1024 ? '${(u.sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB' : '${(u.sizeBytes / 1024).ceil()} KB';
    return TkPressable(
      onTap: _busy ? null : _download,
      semanticLabel: context.t.classes.marking.answer.download(name: u.name),
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        height: 36,
        padding: const EdgeInsets.fromLTRB(10, 0, 12, 0),
        decoration: BoxDecoration(
          color: s.hovered ? tk.paperSunk : tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: tk.ruleStrong),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_busy ? LucideIcons.loaderCircle : LucideIcons.fileText, size: 15, color: tk.inkMuted),
            const SizedBox(width: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 200),
              child: Text(
                u.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: tk.ink),
              ),
            ),
            if (u.sizeBytes > 0) ...[const SizedBox(width: 6), Text(kb, style: TkType.mono(fontSize: 12, color: tk.inkMuted))],
            const SizedBox(width: 6),
            Icon(LucideIcons.download, size: 14, color: tk.inkMuted),
          ],
        ),
      ),
    );
  }
}
