import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../ui/ui.dart';
import '../state/banks_cubit.dart';
import 'bank_stats.dart';
import 'editor/question_editor.dart';
import 'form_bits.dart';
import 'question_card.dart';
import 'type_tabs.dart';

/// The page-level things the detail pane asks for.
class DetailCallbacks {
  const DetailCallbacks({required this.addQuestion, required this.editBank, required this.deleteBank, required this.clearSearch, required this.askZuro});

  final ValueChanged<EditorKind> addQuestion;
  final void Function({bool tags}) editBank;
  final VoidCallback deleteBank, clearSearch, askZuro;
}

/// What the Soon note says when someone picks Label the image.
const labelImageSoonNote = 'Label the image is coming soon: students will label parts of a diagram or place pins on a map.';

/// The Add question menu: every type, a question group, then the ready-made formats. [onSoon]
/// runs when someone picks a type that is planned but not built yet.
List<TkMenuItem> addQuestionItems(ValueChanged<EditorKind> onPick, {required VoidCallback onSoon}) {
  TkMenuItem item(EditorKind k, {String? trailing}) => TkMenuItem(label: k.title, icon: editorIcon(k), trailing: trailing, onTap: () => onPick(k));
  return [
    item(EditorKind.mcq, trailing: 'MCQ'),
    item(EditorKind.msq, trailing: 'MSQ'),
    item(EditorKind.nat),
    item(EditorKind.subjective),
    item(EditorKind.fillBlank),
    item(EditorKind.match),
    item(EditorKind.ordering),
    TkMenuItem(label: 'Label the image', icon: LucideIcons.mapPinned, soon: true, onTap: onSoon),
    const TkMenuItem.divider(),
    item(EditorKind.group, trailing: 'passage + parts'),
    const TkMenuItem.divider(),
    const TkMenuItem.header('Ready-made formats'),
    item(EditorKind.trueFalse),
    item(EditorKind.assertionReason),
    item(EditorKind.essay),
  ];
}

/// The chosen bank: name and options, stats, Zuro's tip, the type tabs and sort, and its questions.
class BankDetail extends StatelessWidget {
  const BankDetail({super.key, required this.state, required this.bank, required this.actions, required this.callbacks, this.editForm});

  final BanksState state;
  final Bank bank;
  final QuestionActions actions;
  final DetailCallbacks callbacks;

  /// The inline Edit bank step, shown in place of the header.
  final Widget? editForm;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final phone = MediaQuery.sizeOf(context).width < 720;
    final cubit = context.read<BanksCubit>();
    return Container(
      constraints: const BoxConstraints(minHeight: 560),
      padding: EdgeInsets.fromLTRB(phone ? 16 : 28, phone ? 18 : 26, phone ? 16 : 28, phone ? 18 : 26),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tk.rule),
      ),
      child: AnimatedSwitcher(
        duration: TkMotion.of(context, const Duration(milliseconds: 260)),
        switchInCurve: TkMotion.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, a) => FadeTransition(
          opacity: a,
          child: SlideTransition(
            position: Tween(begin: const Offset(0, .008), end: Offset.zero).animate(a),
            child: child,
          ),
        ),
        layoutBuilder: (current, previous) => Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
        child: Column(
          key: ValueKey(bank.id),
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedSize(
              duration: TkMotion.of(context, TkMotion.field),
              curve: TkMotion.easeOut,
              alignment: Alignment.topCenter,
              child: editForm ?? _Header(bank: bank, callbacks: callbacks, phone: phone),
            ),
            const SizedBox(height: 20),
            BankStats(questions: state.selectedQuestions ?? const [], bank: bank),
            const SizedBox(height: 20),
            const ZuroTip(),
            InlineError(state.actionError, onDismiss: cubit.dismissError),
            if (state.actionError != null) const SizedBox(height: 14),
            _Toolbar(state: state, phone: phone),
            const SizedBox(height: 14),
            _Questions(state: state, actions: actions, callbacks: callbacks, phone: phone),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.bank, required this.callbacks, required this.phone});

  final Bank bank;
  final DetailCallbacks callbacks;
  final bool phone;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final topic = bankTopic(bank);
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          bank.name,
          style: TkType.display(fontSize: phone ? 26 : 32, color: tk.ink).copyWith(height: 1.1),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text([if (topic.isNotEmpty) topic, 'updated ${tkRelDay(bank.updatedAt)}'].join(' · '), style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
            for (final t in bank.tags) TkTag(t),
          ],
        ),
      ],
    );
    final menu = TkMenu(
      width: 220,
      items: [
        TkMenuItem(label: 'Rename bank', icon: LucideIcons.penLine, onTap: () => callbacks.editBank()),
        TkMenuItem(label: 'Edit tags', icon: LucideIcons.tag, onTap: () => callbacks.editBank(tags: true)),
        const TkMenuItem.divider(),
        TkMenuItem(label: 'Delete bank', icon: LucideIcons.trash2, danger: true, onTap: callbacks.deleteBank),
      ],
      builder: (context, open, isOpen) => TkIconButton(icon: LucideIcons.ellipsis, label: 'Bank options', active: isOpen, onPressed: open),
    );
    final add = AddQuestionButton(onPick: callbacks.addQuestion, alignRight: !phone);
    if (phone) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          title,
          const SizedBox(height: 14),
          Row(
            children: [
              Flexible(child: add),
              const SizedBox(width: 8),
              menu,
            ],
          ),
        ],
      );
    }
    final acts = Row(mainAxisSize: MainAxisSize.min, children: [menu, const SizedBox(width: 8), add]);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: title),
        const SizedBox(width: 20),
        acts,
      ],
    );
  }
}

/// The primary "Add question" button with its type menu; the chevron turns while it is open.
class AddQuestionButton extends StatelessWidget {
  const AddQuestionButton({super.key, required this.onPick, this.alignRight = true});

  final ValueChanged<EditorKind> onPick;
  final bool alignRight;

  @override
  Widget build(BuildContext context) {
    return TkMenu(
      width: 290,
      alignRight: alignRight,
      items: addQuestionItems(onPick, onSoon: () => TkToast.show(context, labelImageSoonNote, icon: LucideIcons.hourglass)),
      builder: (context, open, isOpen) =>
          TkButton(label: 'Add question', icon: LucideIcons.plus, trailingIcon: isOpen ? LucideIcons.chevronUp : LucideIcons.chevronDown, onPressed: open),
    );
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.state, required this.phone});

  final BanksState state;
  final bool phone;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BanksCubit>();
    final qs = state.selectedQuestions ?? const <QuestionSummary>[];
    final mix = typeMixOf(qs);
    final tabs = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: TypeTabs(selected: state.filter, total: qs.length, counts: {for (final t in ItemType.values) t: mix.count(t)}, onChanged: cubit.setFilter),
    );
    final sort = _SortButton(sort: state.sort, onChanged: cubit.setSort);
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 680) {
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [tabs, const SizedBox(height: 10), sort]);
        }
        return Row(
          children: [
            Expanded(
              child: Align(alignment: Alignment.centerLeft, child: tabs),
            ),
            const SizedBox(width: 10),
            sort,
          ],
        );
      },
    );
  }
}

class _SortButton extends StatelessWidget {
  const _SortButton({required this.sort, required this.onChanged});

  final BankSort sort;
  final ValueChanged<BankSort> onChanged;

  static IconData _icon(BankSort s) => switch (s) {
    BankSort.newest => LucideIcons.clock,
    BankSort.hardest => LucideIcons.chartColumn,
    BankSort.mostMarks => LucideIcons.hash,
    BankSort.byType => LucideIcons.layers,
  };

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkMenu(
      width: 220,
      items: [for (final s in BankSort.values) TkMenuItem(label: s.label, icon: _icon(s), checked: s == sort, onTap: () => onChanged(s))],
      builder: (context, open, isOpen) => TkPressable(
        onTap: open,
        semanticLabel: 'Sort: ${sort.label}',
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: s.hovered || isOpen ? tk.paperSunk : tk.paperRaised,
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: Border.all(color: tk.rule),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.arrowUpDown, size: 16, color: tk.inkMuted),
              const SizedBox(width: 6),
              Text(sort.label, style: TkType.sans(fontSize: 14, color: tk.ink)),
              const SizedBox(width: 6),
              AnimatedRotation(
                turns: isOpen ? .5 : 0,
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                curve: TkMotion.easeOut,
                child: Icon(LucideIcons.chevronDown, size: 14, color: tk.inkMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Questions extends StatelessWidget {
  const _Questions({required this.state, required this.actions, required this.callbacks, required this.phone});

  final BanksState state;
  final QuestionActions actions;
  final DetailCallbacks callbacks;
  final bool phone;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BanksCubit>();
    if (state.selectedLoading) return const TkLoading(label: 'Loading the questions…');
    final error = state.selectedError;
    if (error != null) return TkErrorState(message: error, onRetry: cubit.retryQuestions);
    final all = state.selectedQuestions ?? const <QuestionSummary>[];
    final shown = state.visible;
    if (shown.isEmpty) return _empty(context, all);
    return AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 260)),
      switchInCurve: TkMotion.easeOut,
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: ScaleTransition(scale: Tween(begin: .98, end: 1.0).animate(a), child: child),
      ),
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topCenter,
        children: [
          // The outgoing list keeps its own height; the stack (sized by the new one) clips it.
          ...previous.map((p) => Positioned(left: 0, right: 0, top: 0, child: p)),
          ?current,
        ],
      ),
      child: Column(
        key: ValueKey('${state.filter}-${state.sort}'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < shown.length; i++)
            Padding(
              key: ValueKey(shown[i].ref),
              padding: const EdgeInsets.only(bottom: 10),
              child: TkEntrance(
                index: i.clamp(0, 8),
                offset: 12,
                child: QuestionCard(q: shown[i], state: state, actions: actions, compact: phone),
              ),
            ),
        ],
      ),
    );
  }

  Widget _empty(BuildContext context, List<QuestionSummary> all) {
    final cubit = context.read<BanksCubit>();
    if (all.isEmpty) {
      return EmptyArt(
        title: 'No questions yet',
        body: 'Add your first question, or ask Zuro to draft a few from the topic.',
        actions: [
          AddQuestionButton(onPick: callbacks.addQuestion, alignRight: false),
          TkButton(label: 'Ask Zuro', icon: LucideIcons.arrowUp, variant: TkButtonVariant.outline, onPressed: callbacks.askZuro),
        ],
      );
    }
    if (state.query.isNotEmpty) {
      return EmptyArt(
        title: 'Nothing matches “${state.query}”',
        body: 'Try another word, or clear the search.',
        actions: [TkButton(label: 'Clear search', icon: LucideIcons.x, variant: TkButtonVariant.outline, onPressed: callbacks.clearSearch)],
      );
    }
    final type = state.filter;
    return EmptyArt(
      title: type == null ? 'No questions here yet' : (type.isGroup ? 'No question groups here yet' : 'No ${typeShortLabel(type).toLowerCase()} questions here yet'),
      body: 'Switch to All, or add one of this type.',
      actions: [
        TkButton(label: 'Show all', variant: TkButtonVariant.outline, onPressed: () => cubit.setFilter(null)),
        if (type != null)
          TkButton(
            label: 'Add ${typeLongLabel(type).toLowerCase()}',
            icon: LucideIcons.plus,
            variant: TkButtonVariant.outline,
            onPressed: () => callbacks.addQuestion(EditorKind.forItem(type)),
          ),
      ],
    );
  }
}

/// The screen's empty-state art: an icon on a cobalt-soft tile that pops in, a Bricolage title,
/// a muted line and the actions that fill it.
class EmptyArt extends StatelessWidget {
  const EmptyArt({super.key, required this.title, required this.body, this.actions = const [], this.icon = LucideIcons.library});

  final String title;
  final String body;
  final List<Widget> actions;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkEmptyState(
      padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 20),
      title: title,
      body: body,
      art: TweenAnimationBuilder<double>(
        tween: Tween(begin: TkMotion.reduced(context) ? 1 : .6, end: 1),
        duration: TkMotion.of(context, const Duration(milliseconds: 420)),
        curve: TkMotion.spring,
        builder: (context, v, child) => Transform.scale(
          scale: v,
          child: Opacity(opacity: v.clamp(0, 1), child: child),
        ),
        child: Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(color: tk.cobaltSoft, borderRadius: BorderRadius.circular(20)),
          child: Icon(icon, size: 28, color: tk.cobalt),
        ),
      ),
      action: actions.isEmpty ? null : Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 10, children: actions),
    );
  }
}
