import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:tarklo/ui/ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'state/voice_cubit.dart';
import 'widgets/side_panel.dart';
import 'widgets/stage.dart';

/// Talk to Folio: the teacher speaks to Folio in Hindi, Hinglish or English over Gemini Live. The
/// transcript fills in as Folio hears and answers, changes come with a read-back card, and the
/// side panel logs each step and the measured response times. If Folio can't be reached, it says so.
class FolioVoicePage extends StatefulWidget {
  const FolioVoicePage({super.key, this.create, this.attach = const []});

  /// Tests pass a cubit with fake voice plumbing.
  final VoiceCubit Function()? create;

  /// Attached to the conversation (the class, from its Attendance tab).
  final List<ContextChip> attach;

  @override
  State<FolioVoicePage> createState() => _FolioVoicePageState();
}

class _FolioVoicePageState extends State<FolioVoicePage> {
  late final VoiceCubit _cubit = widget.create?.call() ?? VoiceCubit(attach: widget.attach);

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(value: _cubit, child: const FolioVoiceView());
}

class FolioVoiceView extends StatelessWidget {
  const FolioVoiceView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 8),
      child: TkPageFrame(
        child: LayoutBuilder(
          builder: (context, c) {
            final wide = c.maxWidth >= 960;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const TkEntrance(child: _VoiceHeader()),
                const SizedBox(height: 14),
                if (wide)
                  const SizedBox(
                    height: 780,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: TkEntrance(index: 1, child: VoiceStage())),
                        SizedBox(width: 16),
                        SizedBox(width: 340, child: TkEntrance(index: 2, child: VoiceSidePanel())),
                      ],
                    ),
                  )
                else ...[
                  const TkEntrance(index: 1, child: VoiceStage(expand: false)),
                  const SizedBox(height: 16),
                  const TkEntrance(index: 2, child: VoiceSidePanel(expand: false)),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _VoiceHeader extends StatelessWidget {
  const _VoiceHeader();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.folioVoice.page;
    return BlocBuilder<VoiceCubit, VoiceState>(
      buildWhen: (a, b) => a.language != b.language,
      builder: (context, s) {
        final cubit = context.read<VoiceCubit>();
        final back = TkIconButton(icon: LucideIcons.arrowLeft, label: l.back, onPressed: () => GoRouter.maybeOf(context)?.go('/folio'));
        final title = Text(l.title, style: TkType.display(fontSize: 30, color: tk.ink).copyWith(height: 1.1));
        final language = TkMenu(
          width: 220,
          items: [
            for (final lang in VoiceLanguage.values)
              TkMenuItem(
                label: lang.native,
                trailing: lang.note,
                checked: lang == s.language,
                onTap: () {
                  cubit.chooseLanguage(lang);
                  TkToast.show(context, l.languageToast(language: lang.label), icon: LucideIcons.languages);
                },
              ),
          ],
          builder: (context, open, isOpen) => _Chip(
            icon: LucideIcons.languages,
            label: s.language.label,
            semanticLabel: l.languageLabel(language: s.language.label),
            trailing: AnimatedRotation(
              turns: isOpen ? .5 : 0,
              duration: TkMotion.of(context, const Duration(milliseconds: 220)),
              curve: TkMotion.spring,
              child: Icon(LucideIcons.chevronDown, size: 16, color: tk.inkMuted),
            ),
            onTap: open,
          ),
        );
        final typeInstead = _Chip(icon: LucideIcons.keyboard, label: l.typeInstead, onTap: () => GoRouter.maybeOf(context)?.go('/folio'));
        return LayoutBuilder(
          builder: (context, c) {
            if (c.maxWidth < 620) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      back,
                      const SizedBox(width: 8),
                      Expanded(child: title),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(spacing: 8, runSpacing: 8, children: [language, typeInstead]),
                ],
              );
            }
            return Row(
              children: [
                back,
                const SizedBox(width: 12),
                Expanded(child: title),
                language,
                const SizedBox(width: 8),
                typeInstead,
              ],
            );
          },
        );
      },
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.label, required this.onTap, this.trailing, this.semanticLabel});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Widget? trailing;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: semanticLabel ?? label,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: s.hovered ? tk.paperSunk : tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: tk.rule),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: tk.inkMuted),
            const SizedBox(width: 6),
            Text(label, style: TkType.sans(fontSize: 14, color: tk.ink)),
            if (trailing != null) ...[const SizedBox(width: 6), trailing!],
          ],
        ),
      ),
    );
  }
}
