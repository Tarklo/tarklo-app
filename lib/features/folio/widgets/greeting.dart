import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/folio_cubit.dart';
import '../state/folio_models.dart';
import 'folio_bits.dart';

/// A new chat: Folio says hello and offers four starters from the teacher's own day.
/// Choosing one fills the composer (it doesn't send).
class FolioGreeting extends StatelessWidget {
  const FolioGreeting({super.key, required this.onPick});

  final ValueChanged<FolioSuggestion> onPick;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final state = context.watch<FolioCubit>().state;
    final name = state.firstName;
    final l = context.t.folio.greeting;
    return LayoutBuilder(
      builder: (context, c) {
        final inner = (c.maxWidth - 40).clamp(0, 560).toDouble();
        final two = inner >= 460;
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: c.maxHeight - 40),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FolioMascot(state: state.phase.mascot, size: c.maxHeight < 520 ? 72 : 100),
                    const SizedBox(height: 12),
                    Text(
                      name == null ? l.title : l.titleNamed(name: name),
                      textAlign: TextAlign.center,
                      style: TkType.display(fontSize: two ? 32 : 26, color: tk.ink).copyWith(height: 1.1),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l.sub,
                      textAlign: TextAlign.center,
                      style: TkType.sans(fontSize: 15, color: tk.inkMuted),
                    ),
                    const SizedBox(height: 20),
                    if (state.suggestions.isEmpty)
                      const SizedBox(height: 120)
                    else
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          for (var i = 0; i < state.suggestions.length; i++)
                            SizedBox(
                              width: two ? (inner - 10) / 2 : inner,
                              child: FolioAppear(
                                key: ValueKey(state.suggestions[i].text),
                                delay: Duration(milliseconds: 120 + 60 * i),
                                duration: const Duration(milliseconds: 380),
                                child: _SuggestionCard(suggestion: state.suggestions[i], onTap: () => onPick(state.suggestions[i])),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({required this.suggestion, required this.onTap});

  final FolioSuggestion suggestion;
  final VoidCallback onTap;

  static IconData _icon(SuggestionKind k) => switch (k) {
    SuggestionKind.test => LucideIcons.filePlus,
    SuggestionKind.mark => LucideIcons.penLine,
    SuggestionKind.plan => LucideIcons.notebookPen,
    SuggestionKind.student => LucideIcons.userRound,
  };

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: suggestion.text,
      pressScale: .98,
      focusRadius: 16,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, const Duration(milliseconds: 160)),
        curve: TkMotion.easeOut,
        transform: Matrix4.translationValues(0, s.hovered ? -2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: s.hovered ? tk.cobalt : tk.rule, width: 1.5),
          boxShadow: s.hovered ? TkShadow.raise(context) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(_icon(suggestion.kind), size: 18, color: tk.cobalt),
            const SizedBox(height: 6),
            Text(
              suggestion.text,
              style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
            ),
            const SizedBox(height: 2),
            Text(suggestion.sub, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
          ],
        ),
      ),
    );
  }
}
