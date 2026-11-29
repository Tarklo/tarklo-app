import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';
import '../state/zuro_cubit.dart';
import '../state/zuro_models.dart';
import '../state/zuro_state.dart';
import 'composer.dart';
import 'greeting.dart';
import 'messages.dart';
import 'zuro_bits.dart';

/// The middle pane: a header with Zuro acting out what's happening and the chat title, the
/// thread (or the greeting for a new chat), and the composer.
class ZuroConversation extends StatefulWidget {
  const ZuroConversation({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onUpload,
    required this.onSource,
    required this.onNewChat,
    this.leading,
    this.trailing,
    this.showTitle = true,
    this.compact = false,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final void Function({bool addToChat}) onUpload;
  final ValueChanged<String> onSource;
  final VoidCallback onNewChat;

  /// Before Zuro in the header (the chats menu on narrow screens).
  final Widget? leading;

  /// At the end of the header (the context button when that pane is folded away).
  final Widget? trailing;
  final bool showTitle;
  final bool compact;

  @override
  State<ZuroConversation> createState() => _ZuroConversationState();
}

class _ZuroConversationState extends State<ZuroConversation> {
  /// Rows that have already risen in, so scrolling back doesn't replay them.
  final Set<String> _seen = {};
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _pick(ZuroSuggestion s) {
    widget.controller.value = TextEditingValue(
      text: s.text,
      selection: TextSelection.collapsed(offset: s.text.length),
    );
    widget.focusNode.requestFocus();
    if (s.chip != null) context.read<ZuroCubit>().addContext(s.chip!);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ZuroCubit, ZuroState>(
      // A new message: bring the bottom of the thread into view.
      listenWhen: (a, b) => b.items.length > a.items.length && a.threadView == b.threadView,
      listener: (context, state) {
        if (!_scroll.hasClients || _scroll.offset == 0) return;
        _scroll.animateTo(0, duration: TkMotion.of(context, const Duration(milliseconds: 280)), curve: TkMotion.easeOut);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(leading: widget.leading, trailing: widget.trailing, showTitle: widget.showTitle, compact: widget.compact),
          Expanded(child: _body(context)),
          ZuroComposer(controller: widget.controller, focusNode: widget.focusNode, onUpload: widget.onUpload, compact: widget.compact),
        ],
      ),
    );
  }

  Widget _body(BuildContext context) {
    final state = context.watch<ZuroCubit>().state;
    final cubit = context.read<ZuroCubit>();
    final Widget body;
    final String key;
    if (state.showGreeting) {
      key = 'greeting-${state.threadView}';
      body = ZuroGreeting(onPick: _pick);
    } else if (state.threadStatus == LoadStatus.loading) {
      key = 'loading-${state.threadView}';
      body = const TkLoading(label: 'Opening the chat…');
    } else if (state.threadStatus == LoadStatus.error) {
      key = 'error-${state.threadView}';
      body = state.threadError == chatMissingError
          ? TkEmptyState(
              title: "This chat isn't here any more.",
              body: 'It may have been deleted.',
              action: TkButton(label: 'Start a new chat', icon: LucideIcons.plus, variant: TkButtonVariant.outline, onPressed: widget.onNewChat),
            )
          : TkErrorState(message: state.threadError ?? threadLoadError, onRetry: cubit.retryThread);
    } else {
      key = 'thread-${state.threadView}';
      body = _thread(context, state);
    }
    return AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
      reverseDuration: TkMotion.of(context, const Duration(milliseconds: 120)),
      child: KeyedSubtree(key: ValueKey(key), child: body),
    );
  }

  Widget _thread(BuildContext context, ZuroState state) {
    final rows = <(String, Widget Function(double))>[
      for (final item in state.items)
        (
          item.key,
          switch (item) {
            final TeacherItem t => (w) => TeacherBubble(item: t, available: w),
            final ZuroItem z => (w) => ZuroBubble(message: z.message, available: w, onSource: widget.onSource, alwaysShowActions: widget.compact),
            NoticeItem() => (w) => NoticeBubble(available: w),
            final StreamingItem r => (w) => StreamingBubble(item: r, available: w),
            final ConfirmItem c => (w) => ConfirmBubble(item: c, available: w),
          },
        ),
      if (state.phase == ZuroPhase.processing) ('typing', (w) => TypingBubble(available: w)),
    ];
    if (rows.isEmpty) {
      return TkEmptyState(
        art: const TkSparkDisc(size: 40),
        title: 'Nothing here yet.',
        body: 'Ask Zuro something below. Add a class, student or file with + so it knows what you mean.',
        padding: const EdgeInsets.all(24),
      );
    }
    final pad = widget.compact ? 14.0 : 22.0;
    return LayoutBuilder(
      builder: (context, c) {
        final available = c.maxWidth - pad * 2;
        return ListView.builder(
          controller: _scroll,
          reverse: true,
          padding: EdgeInsets.fromLTRB(pad, 20, pad, 12),
          itemCount: rows.length,
          itemBuilder: (context, i) {
            final (key, build) = rows[rows.length - 1 - i];
            return Padding(
              key: ValueKey(key),
              padding: EdgeInsets.only(top: i == rows.length - 1 ? 0 : 16),
              child: ZuroAppear(animate: _seen.add(key), child: build(available)),
            );
          },
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({this.leading, this.trailing, required this.showTitle, required this.compact});

  final Widget? leading;
  final Widget? trailing;
  final bool showTitle;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final state = context.watch<ZuroCubit>().state;
    final phase = state.phase;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 18, vertical: compact ? 10 : 14),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: tk.rule)),
      ),
      child: Row(
        children: [
          // One mascot per view: the greeting carries the big one, so the header shows the spark.
          if (state.showGreeting) const TkSparkDisc(size: 44) else ZuroMascot(state: phase.mascot, size: 36, disc: true),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Zuro',
                style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              _Status(phase: phase),
            ],
          ),
          const SizedBox(width: 12),
          if (leading != null)
            Expanded(
              child: Align(alignment: Alignment.centerRight, child: leading),
            )
          else
            const Spacer(),
          if (showTitle && leading == null)
            Flexible(
              flex: 3,
              child: AnimatedSwitcher(
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                child: Text(
                  state.isNewChat && state.items.isEmpty ? '' : state.title,
                  key: ValueKey(state.title),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: TkType.sans(fontSize: 14, color: tk.inkMuted),
                ),
              ),
            ),
          if (trailing != null) ...[const SizedBox(width: 10), trailing!],
        ],
      ),
    );
  }
}

/// "Ready" with a mint tick-dot; a marigold dot that pulses while Zuro is busy.
class _Status extends StatefulWidget {
  const _Status({required this.phase});

  final ZuroPhase phase;

  @override
  State<_Status> createState() => _StatusState();
}

class _StatusState extends State<_Status> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _Status oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() {
    if (widget.phase.busy && !TkMotion.reduced(context)) {
      if (!_pulse.isAnimating) _pulse.repeat(reverse: true);
    } else {
      _pulse.stop();
      _pulse.value = 0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final color = switch (widget.phase) {
      ZuroPhase.idle || ZuroPhase.done => tk.mintInk,
      ZuroPhase.processing || ZuroPhase.working => tk.marigold,
      ZuroPhase.waiting => tk.marigoldInk,
    };
    return Semantics(
      liveRegion: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _pulse,
            builder: (context, _) => Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 1 - .7 * _pulse.value),
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 6),
          AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 200)),
            reverseDuration: TkMotion.of(context, const Duration(milliseconds: 110)),
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, .2), end: Offset.zero).animate(a),
                child: child,
              ),
            ),
            child: Text(
              widget.phase.label,
              key: ValueKey(widget.phase),
              style: TkType.sans(fontSize: 13, color: tk.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}
