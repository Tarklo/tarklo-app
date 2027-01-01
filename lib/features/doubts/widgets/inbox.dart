import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/doubts_cubit.dart';
import '../state/doubts_logic.dart';
import '../state/doubts_state.dart';
import 'doubt_bits.dart';
import 'doubt_detail.dart';

/// The inbox: Open and Answered tabs, the group filter chip, and the doubts. Opening one shows
/// the shared Doodle chat, the thread and the reply box in place.
class DoubtInbox extends StatelessWidget {
  const DoubtInbox({super.key});

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.doubts.inbox;
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      buildWhen: (a, b) =>
          a.tab != b.tab ||
          a.open != b.open ||
          a.answered != b.answered ||
          a.groupKey != b.groupKey ||
          a.groups != b.groups ||
          a.openId != b.openId ||
          a.leaving != b.leaving ||
          a.detail != b.detail,
      builder: (context, s) {
        final cubit = context.read<DoubtsCubit>();
        final rows = s.inbox;
        final filter = s.tab == InboxTab.open ? s.groupFor(s.groupKey) : null;
        return Container(
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: tk.rule),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: tk.rule)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(LucideIcons.inbox, size: 18, color: tk.ink),
                        const SizedBox(width: 8),
                        Text(
                          l.title,
                          style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Scrolls sideways rather than overflow when a language's tab names are long.
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: TkTabs<InboxTab>(
                        dense: true,
                        selected: s.tab,
                        onChanged: cubit.chooseTab,
                        tabs: [
                          TkTab(value: InboxTab.open, label: l.open, count: s.open.length),
                          TkTab(
                            value: InboxTab.answered,
                            label: s.answered.isEmpty ? l.answered : l.answeredCount(n: s.answered.length),
                          ),
                        ],
                      ),
                    ),
                    SmoothSize(
                      alignment: Alignment.topLeft,
                      child: filter == null
                          ? const SizedBox(width: double.infinity)
                          : Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: _FilterChip(label: '${filter.classInfo.name} · ${whereLabel(filter.where)}', onClear: cubit.clearGroupFilter),
                            ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 10),
                child: rows.isEmpty
                    ? _EmptyInbox(tab: s.tab)
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var i = 0; i < rows.length; i++)
                            _Divided(
                              key: ValueKey('${s.tab.name}-${rows[i].id}'),
                              first: i == 0,
                              hide: s.openId == rows[i].id || (i > 0 && s.openId == rows[i - 1].id),
                              child: DoubtRow(doubt: rows[i], open: s.openId == rows[i].id, leaving: s.leaving.contains(rows[i].id)),
                            ),
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Divided extends StatelessWidget {
  const _Divided({super.key, required this.first, required this.hide, required this.child});

  final bool first;
  final bool hide;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: first ? null : Border(top: BorderSide(color: hide ? Colors.transparent : context.tk.rule)),
      ),
      child: child,
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.onClear});

  final String label;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: TkMotion.reduced(context) ? 1 : .7, end: 1),
      duration: TkMotion.of(context, const Duration(milliseconds: 240)),
      curve: TkMotion.spring,
      builder: (context, v, c) => Transform.scale(scale: v, alignment: Alignment.centerLeft, child: c),
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 3, 4, 3),
        decoration: BoxDecoration(color: tk.ink, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 12.5, color: tk.paper),
              ),
            ),
            const SizedBox(width: 4),
            TkPressable(
              onTap: onClear,
              semanticLabel: context.t.doubts.inbox.showAll,
              pressScale: .9,
              builder: (context, s) => Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: tk.paper.withValues(alpha: s.hovered ? .15 : 0),
                  shape: BoxShape.circle,
                ),
                child: Icon(LucideIcons.x, size: 13, color: tk.paper),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyInbox extends StatelessWidget {
  const _EmptyInbox({required this.tab});

  final InboxTab tab;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final open = tab == InboxTab.open;
    final l = context.t.doubts.inbox;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        children: [
          Icon(open ? LucideIcons.circleCheck : LucideIcons.inbox, size: 28, color: open ? tk.mintInk : tk.inkMuted),
          const SizedBox(height: 8),
          Text(
            open ? l.emptyOpen : l.emptyAnswered,
            textAlign: TextAlign.center,
            style: TkType.sans(fontSize: 14, color: tk.inkMuted),
          ),
        ],
      ),
    );
  }
}

/// One doubt: the student's words (and an English line when there is one), the kind, Doodle's
/// notes, where it came from and when. Tapping opens it in place.
class DoubtRow extends StatelessWidget {
  const DoubtRow({super.key, required this.doubt, required this.open, required this.leaving});

  final Doubt doubt;
  final bool open;
  final bool leaving;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.doubts.inbox;
    final d = doubt;
    final cubit = context.read<DoubtsCubit>();
    final kind = kindLabel(d.kind);
    final english = d.textEnglish?.trim();
    final head = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TkAvatar(initials: d.student.initials, seed: d.student.id, size: 34),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: d.student.name,
                      style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                    TextSpan(
                      text: ' · ${d.classInfo.name}',
                      style: TkType.sans(fontSize: 14, color: tk.inkMuted),
                    ),
                  ],
                ),
              ),
              if (kind != null || d.status != DoubtStatus.open) ...[
                const SizedBox(height: 4),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    if (kind != null) TkPill(label: kind, icon: d.kind == DoubtKind.extension ? LucideIcons.calendar : LucideIcons.penLine, tone: TkTone.cobalt),
                    if (d.status != DoubtStatus.open)
                      TkPill(
                        label: statusLabel(d.status),
                        icon: d.status == DoubtStatus.inClass ? LucideIcons.presentation : LucideIcons.check,
                        tone: d.status == DoubtStatus.inClass ? TkTone.neutral : TkTone.mint,
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 3),
              Text(
                d.text,
                maxLines: open ? null : 3,
                overflow: open ? null : TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
              ),
              if (english != null && english.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    english,
                    style: TkType.sans(fontSize: 12.5, color: tk.inkMuted).copyWith(height: 18 / 12.5),
                  ),
                ),
              for (final note in d.doodleNote)
                if (note.trim().isNotEmpty) _DoodleNote(note.trim()),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(d.where == null ? LucideIcons.messageCircleQuestion : LucideIcons.fileText, size: 14, color: tk.inkMuted),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      whereLabel(d.where),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(doubtsAgo(d.createdAt.toLocal()), style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
      ],
    );

    final header = TkPressable(
      onTap: () => cubit.toggle(d.id),
      semanticLabel: open ? l.closeDoubt(name: d.student.name) : l.openDoubt(name: d.student.name),
      pressScale: open ? 1 : .99,
      focusRadius: 16,
      builder: (context, st) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        padding: EdgeInsets.fromLTRB(10, 12, 10, open ? 0 : 12),
        decoration: BoxDecoration(color: !open && st.hovered ? tk.paperSunk : tk.paperSunk.clear, borderRadius: BorderRadius.circular(16)),
        child: head,
      ),
    );

    final reduced = TkMotion.reduced(context);
    return AnimatedSlide(
      offset: Offset(leaving && !reduced ? .04 : 0, 0),
      duration: TkMotion.of(context, const Duration(milliseconds: 240)),
      curve: TkMotion.easeOut,
      child: AnimatedOpacity(
        opacity: leaving ? 0 : 1,
        duration: TkMotion.of(context, const Duration(milliseconds: 240)),
        child: AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          decoration: BoxDecoration(color: open ? tk.paperSunk : tk.paperSunk.clear, borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              header,
              SmoothSize(
                alignment: Alignment.topLeft,
                child: open
                    ? Padding(
                        padding: EdgeInsets.fromLTRB(MediaQuery.sizeOf(context).width < 560 ? 10 : 54, 10, 10, 12),
                        child: DoubtDetailPanel(doubt: d),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DoodleNote extends StatelessWidget {
  const _DoodleNote(this.note);

  final String note;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final prefix = context.t.doubts.inbox.doodlePrefix;
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 18,
            height: 18,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: tk.marigoldSoft, shape: BoxShape.circle),
            child: TkSpark(size: 12, color: tk.marigoldInk),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '$prefix ',
                    style: TkType.sans(fontSize: 12.5, fontWeight: FontWeight.w600, color: tk.marigoldInk),
                  ),
                  TextSpan(
                    text: note,
                    style: TkType.sans(fontSize: 12.5, color: tk.marigoldInk),
                  ),
                ],
              ),
              style: const TextStyle(height: 18 / 12.5),
            ),
          ),
        ],
      ),
    );
  }
}
