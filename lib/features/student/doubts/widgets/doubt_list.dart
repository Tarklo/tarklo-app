import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/doubts_cubit.dart';
import '../state/doubts_logic.dart';
import '../state/doubts_state.dart';

/// A raised box with 24px corners, like the wireframe's `.box`.
class DoubtsBox extends StatelessWidget {
  const DoubtsBox({super.key, required this.child, this.padding = const EdgeInsets.fromLTRB(20, 18, 20, 18)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tk.rule),
      ),
      child: child,
    );
  }
}

/// A status pill: icon and word in a calm tone.
class DoubtStatusPill extends StatelessWidget {
  const DoubtStatusPill(this.status, {super.key});

  final DoubtStatus status;

  @override
  Widget build(BuildContext context) {
    final look = doubtLook(status);
    return TkPill(label: look.label, icon: look.icon, tone: look.tone);
  }
}

/// The Open and Solved lists.
class DoubtList extends StatelessWidget {
  const DoubtList({super.key, required this.onTab, required this.onSelect});

  final ValueChanged<DoubtsTab> onTab;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      buildWhen: (a, b) => a.doubts != b.doubts || a.tab != b.tab || a.selectedId != b.selectedId || a.status != b.status,
      builder: (context, state) {
        final Widget body;
        if (state.status == DoubtsLoad.loading) {
          body = const TkLoading(label: 'Loading your doubts…', padding: EdgeInsets.all(32));
        } else if (state.status == DoubtsLoad.error) {
          body = TkErrorState(message: state.error ?? doubtsLoadError, onRetry: () => context.read<DoubtsCubit>().load(), padding: const EdgeInsets.all(24));
        } else if (state.visible.isEmpty) {
          body = TkEmptyState(
            art: Icon(LucideIcons.circleCheck, size: 28, color: tk.mintInk),
            title: state.tab == DoubtsTab.open ? 'Nothing open' : 'Nothing solved yet',
            body: state.tab == DoubtsTab.open ? 'When Pilo passes a doubt to your teacher, it shows up here with their reply.' : 'Doubts you mark as solved move here.',
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 28),
          );
        } else {
          body = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < state.visible.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: TkEntrance(
                    key: ValueKey('doubt-${state.tab.wire}-${state.visible[i].id}'),
                    index: i.clamp(0, 6),
                    offset: 10,
                    child: _DoubtRow(doubt: state.visible[i], selected: state.visible[i].id == state.selectedId, onTap: () => onSelect(state.visible[i].id)),
                  ),
                ),
            ],
          );
        }
        return DoubtsBox(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: TkTabs<DoubtsTab>(
                  tabs: [for (final t in DoubtsTab.values) TkTab(value: t, label: state.status == DoubtsLoad.loaded ? '${t.label} · ${state.count(t)}' : t.label)],
                  selected: state.tab,
                  onChanged: onTab,
                ),
              ),
              const SizedBox(height: 10),
              AnimatedSwitcher(
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                child: KeyedSubtree(key: ValueKey('${state.tab}-${state.status}'), child: body),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 12, 4, 0),
                child: Text(
                  "Ask Pilo first. If hints aren't enough, Pilo offers to pass your doubt on, with where you got stuck. Only that teacher sees it.",
                  style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DoubtRow extends StatelessWidget {
  const _DoubtRow({required this.doubt, required this.selected, required this.onTap});

  final Doubt doubt;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final d = doubt;
    final subject = d.classInfo.subject.trim().isNotEmpty ? d.classInfo.subject.trim() : d.classInfo.name;
    return TkPressable(
      onTap: onTap,
      semanticLabel: d.text,
      pressScale: .99,
      focusRadius: 16,
      builder: (context, s) => Semantics(
        selected: selected,
        child: AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          curve: TkMotion.easeOut,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected ? tk.paperRaised : (s.hovered ? tk.paperSunk : Colors.transparent),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: selected ? tk.ink : Colors.transparent, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  DoubtStatusPill(d.status),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      subject,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(whenLabel(d.lastMessageAt), style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                d.text,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 14.5, color: tk.ink).copyWith(height: 20 / 14.5),
              ),
              const SizedBox(height: 2),
              Text(
                whereLabel(d),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
