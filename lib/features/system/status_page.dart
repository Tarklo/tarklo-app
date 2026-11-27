import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/connection_status.dart';
import 'package:tarklo/ui/ui.dart';

import '../student/classes/widgets/code_boxes.dart';

/// The full-page states a person can land on when something is off: not found, a server error,
/// no connection, maintenance, no access, an expired invite. They share one frame (the
/// Tarklo lockup and a way home) and one shape: an illustration tile, a code, what happened, and
/// what to do next. Nothing says it is the person's fault.
enum StatusKind {
  notFound('404'),
  serverError('500'),
  offline('offline'),
  maintenance('maintenance'),
  noAccess('403'),
  expiredLink('expired');

  const StatusKind(this.wire);

  /// The segment in `/status/:kind`.
  final String wire;

  static StatusKind? fromWire(String? wire) {
    for (final kind in values) {
      if (kind.wire == wire) return kind;
    }
    return null;
  }
}

/// Home for anyone: the loading page restores the session and opens Today for the right role,
/// or the sign-in when there is none.
void _goHome(BuildContext context) => context.go('/');

/// The page frame: Tarklo lockup top left, Go to Today top right, content centred below.
class StatusFrame extends StatelessWidget {
  const StatusFrame({super.key, required this.child, this.wide = false});

  final Widget child;

  /// A 900px column for pages with more than a centred message (coming soon); default 560px.
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final evening = Theme.of(context).brightness == Brightness.dark;
    final phone = MediaQuery.sizeOf(context).width < 600;
    return Material(
      color: tk.paper,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: phone ? 16 : 32, vertical: 16),
              child: Row(
                children: [
                  Semantics(label: 'Tarklo', child: SvgPicture.asset(evening ? TkAssets.lockupEvening : TkAssets.lockup, height: 30)),
                  const Spacer(),
                  TkButton(label: 'Go to Today', icon: LucideIcons.house, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: () => _goHome(context)),
                ],
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, c) => SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(phone ? 20 : 32, 8, phone ? 20 : 32, 40),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: c.maxHeight - 48),
                    child: Center(
                      child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 560), child: child),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Content rising 12px into place as it fades in (420ms). Reduced motion: no movement.
class StatusRise extends StatelessWidget {
  const StatusRise({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: TkMotion.reduced(context) ? 1 : 0, end: 1),
      duration: TkMotion.of(context, const Duration(milliseconds: 420)),
      curve: TkMotion.easeOut,
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, 12 * (1 - v)), child: child),
      ),
      child: child,
    );
  }
}

/// The 132px rounded tile with a 60px icon, popping in on a spring.
class StatusIllustration extends StatelessWidget {
  const StatusIllustration({super.key, required this.icon, this.tone = TkTone.neutral, this.size = 132});

  final IconData icon;
  final TkTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final fg = tone == TkTone.neutral ? tk.inkMuted : tone.ink(tk);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: TkMotion.reduced(context) ? 1 : .6, end: 1),
      duration: TkMotion.of(context, const Duration(milliseconds: 480)),
      curve: TkMotion.spring,
      builder: (context, v, child) => Opacity(
        opacity: v.clamp(0, 1),
        child: Transform.scale(scale: v, child: child),
      ),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: tone.soft(tk), borderRadius: BorderRadius.circular(size * .27)),
        child: Icon(icon, size: size * .45, color: fg),
      ),
    );
  }
}

/// One status page. [kind] picks the words and the actions; the rest feed those actions.
class StatusPage extends StatefulWidget {
  const StatusPage({super.key, required this.kind, this.onRetry, this.errorId, this.backBy});

  final StatusKind kind;

  /// Try again for a server error. Defaults to going home.
  final Future<void> Function()? onRetry;

  /// Shown on a server error so support can find it ("TK-5Q2-81F"), with a Copy button.
  final String? errorId;

  /// When maintenance should end. Shows the time and a countdown; without it the page just
  /// says Tarklo will be back soon.
  final DateTime? backBy;

  @override
  State<StatusPage> createState() => _StatusPageState();
}

class _StatusPageState extends State<StatusPage> {
  bool _busy = false;
  bool _recovered = false;
  Timer? _clock;
  Duration _left = Duration.zero;

  @override
  void initState() {
    super.initState();
    final until = widget.backBy;
    if (widget.kind == StatusKind.maintenance && until != null) {
      _tick(until);
      _clock = Timer.periodic(const Duration(seconds: 1), (_) => _tick(until));
    }
  }

  void _tick(DateTime until) {
    final left = until.difference(DateTime.now());
    if (!mounted) return;
    setState(() => _left = left.isNegative ? Duration.zero : left);
  }

  @override
  void dispose() {
    _clock?.cancel();
    super.dispose();
  }

  Future<void> _retry() async {
    setState(() => _busy = true);
    try {
      if (widget.kind == StatusKind.offline) {
        final back = await ConnectionStatus.instance.check();
        if (mounted && back) setState(() => _recovered = true);
      } else {
        await (widget.onRetry ?? () async => _goHome(context))();
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _back() => context.canPop() ? context.pop() : _goHome(context);

  String get _countdown {
    final m = _left.inMinutes.toString().padLeft(2, '0');
    final s = (_left.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final phone = MediaQuery.sizeOf(context).width < 600;
    final home = TkButton(label: 'Go to Today', variant: TkButtonVariant.outline, onPressed: () => _goHome(context));
    final retry = TkButton(label: 'Try again', icon: LucideIcons.refreshCw, busy: _busy, busyLabel: 'Trying', onPressed: _retry);

    late final IconData icon;
    TkTone tone = TkTone.neutral;
    String? code;
    late final String title;
    late final String body;
    var actions = <Widget>[];
    var extra = <Widget>[];

    switch (widget.kind) {
      case StatusKind.notFound:
        icon = LucideIcons.fileQuestionMark;
        code = '404';
        title = "This page isn't here";
        body = 'The link may be old, or the page was moved or deleted. Nothing you did went wrong.';
        actions = [
          TkButton(label: 'Go to Today', onPressed: () => _goHome(context)),
          TkButton(label: 'Go back', icon: LucideIcons.arrowLeft, variant: TkButtonVariant.outline, onPressed: _back),
        ];
      case StatusKind.serverError:
        icon = LucideIcons.cloudAlert;
        tone = TkTone.coral;
        code = '500';
        title = 'Something went wrong on our side';
        body = "We couldn't load this page. Try again in a moment.";
        actions = [retry, home];
        final id = widget.errorId;
        if (id != null) {
          extra = [
            const SizedBox(height: 20),
            _ErrorId(id: id),
            const SizedBox(height: 10),
            Text(
              'If it keeps happening, send this code to support@tarklo.app.',
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 14, color: tk.inkMuted),
            ),
          ];
        }
      case StatusKind.offline:
        if (_recovered) {
          icon = LucideIcons.wifi;
          tone = TkTone.mint;
          title = "You're back online";
          body = 'Tarklo can reach the server again.';
          actions = [TkButton(label: 'Continue', onPressed: _back)];
        } else {
          icon = LucideIcons.wifiOff;
          title = "You're offline";
          body = "This page needs the internet. Check your connection, then try again.";
          actions = [retry];
        }
      case StatusKind.maintenance:
        icon = LucideIcons.wrench;
        tone = TkTone.marigold;
        title = 'Tarklo is being updated';
        final until = widget.backBy;
        body = until == null ? "We'll be back soon. Nothing is lost." : "We'll be back by ${DateFormat('h:mm a').format(until)}. Nothing is lost.";
        if (until != null && _left > Duration.zero) {
          extra = [
            const SizedBox(height: 4),
            Text(
              _countdown,
              style: TkType.mono(fontSize: 30, fontWeight: FontWeight.w600, color: tk.ink),
            ),
          ];
        }
        actions = [retry];
      case StatusKind.noAccess:
        icon = LucideIcons.lock;
        tone = TkTone.cobalt;
        code = '403';
        title = "You don't have access to this";
        body = "It belongs to a class you're not in, or its owner hasn't shared it with you.";
        actions = [TkButton(label: 'Go to Today', onPressed: () => _goHome(context))];
      case StatusKind.expiredLink:
        icon = LucideIcons.link2Off;
        title = 'This invite link has expired';
        body = 'Class links stop working after 7 days, or when the teacher makes a new code. Ask for a new one, or type the code from the board.';
        extra = [_JoinWithCode(phone: phone)];
    }

    // Maintenance puts the clock between the sentence and the button.
    final spaceBeforeActions = widget.kind == StatusKind.maintenance && extra.isNotEmpty;

    return StatusFrame(
      child: StatusRise(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            StatusIllustration(icon: icon, tone: tone),
            const SizedBox(height: 22),
            if (code != null)
              Text(
                code,
                style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: tk.inkMuted),
              ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TkType.display(fontSize: phone ? 32 : 44, color: tk.ink).copyWith(height: 1.05, letterSpacing: -.025 * (phone ? 32 : 44)),
            ),
            const SizedBox(height: 10),
            Text(
              body,
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 16, color: tk.inkMuted).copyWith(height: 1.5),
            ),
            if (spaceBeforeActions) ...extra,
            const SizedBox(height: 22),
            if (actions.isNotEmpty) Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: actions),
            if (!spaceBeforeActions) ...extra,
          ],
        ),
      ),
    );
  }
}

/// The error code in a small pill with a Copy button.
class _ErrorId extends StatelessWidget {
  const _ErrorId({required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 5, 6, 5),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Error $id', style: TkType.mono(fontSize: 12.5, color: tk.inkMuted)),
          const SizedBox(width: 8),
          TkPressable(
            semanticLabel: 'Copy error code',
            onTap: () async {
              await Clipboard.setData(ClipboardData(text: id));
              if (context.mounted) TkToast.show(context, 'Error code copied');
            },
            builder: (context, s) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(color: tk.paperRaised, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
              child: Text(
                'Copy',
                style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.ink),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The six-letter code boxes on the expired-invite page; Join opens the student's Classes with
/// the code filled in, where the class is looked up.
class _JoinWithCode extends StatefulWidget {
  const _JoinWithCode({required this.phone});

  final bool phone;

  @override
  State<_JoinWithCode> createState() => _JoinWithCodeState();
}

class _JoinWithCodeState extends State<_JoinWithCode> {
  String _code = '';

  void _join() {
    if (_code.length < CodeBoxes.length) {
      TkToast.show(context, 'Type all ${CodeBoxes.length} letters', icon: LucideIcons.circleAlert);
      return;
    }
    context.go('/student/classes?code=$_code');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: widget.phone ? 320 : 360),
          child: CodeBoxes(value: _code, onChanged: (v) => setState(() => _code = v), onSubmit: _join, height: 54),
        ),
        const SizedBox(height: 16),
        TkButton(label: 'Join with code', onPressed: _join),
      ],
    );
  }
}
