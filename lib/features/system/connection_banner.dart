import 'dart:async';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/connection_status.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

enum _Phase { hidden, offline, checking, back }

/// Wraps the whole app. When a request can't reach Tarklo, an ink bar drops in at the top
/// ("You're offline") and the page stays where it is. It checks again every few seconds, or
/// now when the person taps Try now, then says "Back online" for a moment and leaves.
class ConnectionBanner extends StatefulWidget {
  const ConnectionBanner({super.key, required this.child});

  final Widget child;

  @override
  State<ConnectionBanner> createState() => _ConnectionBannerState();
}

class _ConnectionBannerState extends State<ConnectionBanner> {
  static const _recheck = Duration(seconds: 8);

  final _status = ConnectionStatus.instance;
  _Phase _phase = _Phase.hidden;
  Timer? _poll, _hide;

  @override
  void initState() {
    super.initState();
    _status.addListener(_changed);
    if (!_status.value) _changed();
  }

  @override
  void dispose() {
    _status.removeListener(_changed);
    _poll?.cancel();
    _hide?.cancel();
    super.dispose();
  }

  void _changed() {
    if (!mounted) return;
    if (!_status.value) {
      _hide?.cancel();
      _poll ??= Timer.periodic(_recheck, (_) => _status.check());
      setState(() => _phase = _Phase.offline);
    } else if (_phase != _Phase.hidden) {
      _poll?.cancel();
      _poll = null;
      setState(() => _phase = _Phase.back);
      _hide = Timer(const Duration(milliseconds: 1800), () {
        if (mounted) setState(() => _phase = _Phase.hidden);
      });
    }
  }

  Future<void> _tryNow() async {
    setState(() => _phase = _Phase.checking);
    final back = await _status.check();
    if (mounted && !back) setState(() => _phase = _Phase.offline);
  }

  @override
  Widget build(BuildContext context) {
    final show = _phase != _Phase.hidden;
    return Column(
      children: [
        AnimatedSize(
          duration: TkMotion.of(context, const Duration(milliseconds: 300)),
          curve: TkMotion.easeOut,
          alignment: Alignment.topCenter,
          child: show ? _Bar(phase: _phase, onTryNow: _tryNow) : const SizedBox(width: double.infinity),
        ),
        Expanded(child: widget.child),
      ],
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.phase, required this.onTryNow});

  final _Phase phase;
  final VoidCallback onTryNow;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.system.banner;
    final back = phase == _Phase.back;
    final (icon, text) = switch (phase) {
      _Phase.back => (LucideIcons.wifi, l.back),
      _Phase.checking => (LucideIcons.loaderCircle, l.checking),
      _ => (LucideIcons.wifiOff, l.offline),
    };
    return Semantics(
      liveRegion: true,
      child: Material(
        color: back ? tk.mintInk : tk.ink,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 17, color: tk.paper),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(text, style: TkType.sans(fontSize: 14, color: tk.paper)),
                ),
                if (phase == _Phase.offline) ...[
                  const SizedBox(width: 12),
                  TkPressable(
                    onTap: onTryNow,
                    semanticLabel: l.tryNow,
                    builder: (context, s) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: tk.paper.withValues(alpha: s.hovered ? .24 : .14),
                        borderRadius: BorderRadius.circular(TkSize.radiusPill),
                      ),
                      child: Text(
                        l.tryNow,
                        style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.paper),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
