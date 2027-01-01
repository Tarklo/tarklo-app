// Profile (names, phone, board) and Language and voice (8 languages in their own script,
// Doodle's speaking speed, English lines).

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../profile_fields.dart';
import '../state/profile_cubit.dart';
import 'profile_parts.dart';
import 'package:tarklo/i18n/app_language.dart';
import 'package:tarklo/i18n/app_locale.dart';

class ProfileDetailsSection extends StatelessWidget {
  const ProfileDetailsSection({super.key, required this.settings, this.email, this.className});

  final UserSettings settings;

  /// The signed-in account, from the session.
  final String? email;
  final String? className;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = settings;
    final f = context.t.student.profile.details;
    final name = '${s.firstName} ${s.lastName}'.trim();
    final header = Row(
      children: [
        // No photo upload yet: initials in the student's cobalt.
        Container(
          width: 72,
          height: 72,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: tk.actionSoft, shape: BoxShape.circle),
          child: Text(
            initialsOf(s.firstName, s.lastName, fallback: email ?? ''),
            style: TkType.sans(fontSize: 24, fontWeight: FontWeight.w700, color: tk.actionInk),
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name.isEmpty ? f.yourName : name,
                style: TkType.sans(fontSize: 20, fontWeight: FontWeight.w600, color: name.isEmpty ? tk.inkMuted : tk.ink),
              ),
              if (className != null && className!.isNotEmpty) Text(className!, style: TkType.sans(fontSize: 13.5, color: tk.inkMuted)),
              if (email != null && email!.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  f.signedInAs(email: email!),
                  style: TkType.sans(fontSize: 13.5, color: tk.inkMuted),
                ),
              ],
            ],
          ),
        ),
      ],
    );
    final fields = <Widget>[
      SavingTextField(
        field: ProfileField.firstName,
        label: f.firstName,
        value: s.firstName,
        validate: validateFirstName,
        apply: (s, v) => s.copyWith(firstName: v),
      ),
      SavingTextField(
        field: ProfileField.lastName,
        label: f.lastName,
        value: s.lastName,
        validate: validateLastName,
        help: f.lastNameHelp,
        apply: (s, v) => s.copyWith(lastName: v),
      ),
      SavingTextField(
        field: ProfileField.classmateName,
        label: f.classmateName,
        value: s.classmateName,
        hint: suggestedClassmateName(s.firstName, s.lastName),
        validate: validateClassmateName,
        apply: (s, v) => s.copyWith(classmateName: v),
      ),
      SavingTextField(
        field: ProfileField.phone,
        label: f.phone,
        value: s.phone,
        hint: '+91',
        icon: LucideIcons.phone,
        mono: true,
        keyboardType: TextInputType.phone,
        validate: validatePhone,
        apply: (s, v) => s.copyWith(phone: v),
      ),
      SavingSelect(
        field: ProfileField.board,
        label: f.board,
        value: s.board,
        choices: boardChoices(s.board),
        display: boardLabel,
        apply: (s, v) => s.copyWith(board: v),
      ),
    ];
    return SectionBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, c) {
              if (c.maxWidth < 560) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [for (final f in fields) Padding(padding: const EdgeInsets.only(bottom: 10), child: f)],
                );
              }
              final w = (c.maxWidth - 14) / 2;
              return Wrap(
                spacing: 14,
                runSpacing: 10,
                children: [for (final f in fields) SizedBox(width: w, child: f)],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// The text style a language's own script needs: Mukta for Devanagari (brand book), Noto Sans
/// for the other scripts. Loaded only when shown.
TextStyle scriptStyle(String code, TextStyle s) {
  final String? family = switch (code) {
    'hi' || 'mr' => GoogleFonts.mukta(fontWeight: s.fontWeight).fontFamily,
    'ta' => GoogleFonts.notoSansTamil(fontWeight: s.fontWeight).fontFamily,
    'te' => GoogleFonts.notoSansTelugu(fontWeight: s.fontWeight).fontFamily,
    'bn' => GoogleFonts.notoSansBengali(fontWeight: s.fontWeight).fontFamily,
    'gu' => GoogleFonts.notoSansGujarati(fontWeight: s.fontWeight).fontFamily,
    'kn' => GoogleFonts.notoSansKannada(fontWeight: s.fontWeight).fontFamily,
    _ => null,
  };
  if (family == null) return s;
  return s.copyWith(fontFamilyFallback: [...?s.fontFamilyFallback, family]);
}

class LanguageSection extends StatelessWidget {
  const LanguageSection({super.key, required this.settings});

  final UserSettings settings;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final f = context.t.student.profile.language;
    final s = settings;
    final chosen = languageFor(s.language).code;
    final langSave = context.select<ProfileCubit, FieldSave>((c) => c.state.saveOf(ProfileField.language));
    final speedSave = context.select<ProfileCubit, FieldSave>((c) => c.state.saveOf(ProfileField.doodleSpeed));
    void pick(String code) {
      if (code == s.language) return;
      final cubit = context.read<ProfileCubit>();
      cubit.save(ProfileField.language, cubit.state.settings.copyWith(language: code));
      // The server's one language setting is for buttons and Doodle's replies, so the app follows
      // it when it is a language the app has been translated into (the others stay as they are).
      final locale = AppLocale.values.where((l) => l.languageCode == code).firstOrNull;
      if (locale != null) AppLanguage.choose(locale);
    }

    return SectionBox(
      title: f.title,
      sub: f.sub,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LayoutBuilder(
            builder: (context, c) {
              final cols = c.maxWidth >= 640 ? 4 : 2;
              final w = (c.maxWidth - 8 * (cols - 1)) / cols;
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final l in studentLanguages)
                    SizedBox(
                      width: w,
                      child: _LanguageCard(language: l, selected: l.code == chosen, onTap: () => pick(l.code)),
                    ),
                ],
              );
            },
          ),
          SaveNote(save: langSave),
          const SizedBox(height: 14),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 8,
            children: [
              Text(
                f.speed,
                style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.ink),
              ),
              TkTabs<DoodleSpeed>(
                dense: true,
                tabs: [for (final v in DoodleSpeed.values) TkTab(value: v, label: speedLabel(v))],
                selected: s.doodleSpeed,
                onChanged: (v) {
                  if (v == s.doodleSpeed) return;
                  final cubit = context.read<ProfileCubit>();
                  cubit.save(ProfileField.doodleSpeed, cubit.state.settings.copyWith(doodleSpeed: v));
                },
              ),
            ],
          ),
          SaveNote(save: speedSave),
          const SizedBox(height: 6),
          const RowRule(),
          SavingSwitch(
            field: ProfileField.englishLines,
            label: f.englishLines,
            help: f.englishHelp,
            value: s.englishLines,
            apply: (s, v) => s.copyWith(englishLines: v),
          ),
        ],
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({required this.language, required this.selected, required this.onTap});

  final StudentLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: language.english,
        focusRadius: 14,
        pressScale: .98,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          curve: TkMotion.easeOut,
          transform: Matrix4.translationValues(0, s.hovered && !selected ? -2 : 0, 0),
          padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
          decoration: BoxDecoration(
            color: selected ? tk.actionSoft : tk.paperRaised,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? tk.actionInk : (s.hovered ? tk.ruleStrong : tk.ruleStrong.withValues(alpha: .6)), width: 1.5),
            boxShadow: s.hovered && !selected ? TkShadow.raise(context) : null,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      language.native,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: scriptStyle(language.code, TkType.sans(fontSize: 17, fontWeight: FontWeight.w500, color: tk.ink)),
                    ),
                    Text(language.english, style: TkType.sans(fontSize: 12, color: selected ? tk.actionInk : tk.inkMuted)),
                  ],
                ),
              ),
              AnimatedScale(
                scale: selected ? 1 : 0,
                duration: TkMotion.of(context, const Duration(milliseconds: 220)),
                curve: TkMotion.spring,
                child: Icon(LucideIcons.check, size: 16, color: tk.actionInk),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
