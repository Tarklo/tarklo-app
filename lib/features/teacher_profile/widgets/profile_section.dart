import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/profile/profile_fields.dart' show initialsOf;
import 'package:tarklo/i18n/app_language.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/teacher_profile_cubit.dart';
import '../teacher_profile_fields.dart';
import 'teacher_parts.dart';

/// Profile: the photo and name, what students see, the account details, Tarklo's language, and
/// a line for students and parents.
class TeacherProfileSection extends StatelessWidget {
  const TeacherProfileSection({super.key, required this.settings, required this.subjects, required this.email});

  final UserSettings settings;
  final List<String> subjects;
  final String? email;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final tk = context.tk;
    final tp = t.teacherProfile.profile;
    final fullName = '${settings.firstName} ${settings.lastName}'.trim();
    final cubit = context.read<TeacherProfileCubit>();
    final teacher = settings.teacher;

    final header = LayoutBuilder(
      builder: (context, c) {
        final narrow = c.maxWidth < 520;
        final who = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              fullName.isEmpty ? (email ?? '') : fullName,
              style: TkType.sans(fontSize: 21, fontWeight: FontWeight.w600, color: tk.ink),
            ),
            const SizedBox(height: 2),
            Text(subjects.isEmpty ? tp.teacher : subjects.join(' · '), style: TkType.sans(fontSize: 13.5, color: tk.inkMuted)),
            if (email != null && email!.isNotEmpty)
              Text(
                tp.signedInAs(email: email!),
                style: TkType.sans(fontSize: 13.5, color: tk.inkMuted),
              ),
          ],
        );
        final photo = Tooltip(
          message: tp.photoSoon,
          child: TkButton(label: tp.changePhoto, icon: LucideIcons.camera, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: null),
        );
        final avatar = TkAvatar(
          initials: initialsOf(settings.firstName, settings.lastName, fallback: email ?? ''),
          size: 84,
          tone: TkTone.marigold,
        );
        if (narrow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  avatar,
                  const SizedBox(width: 16),
                  Expanded(child: who),
                ],
              ),
              const SizedBox(height: 12),
              photo,
            ],
          );
        }
        return Row(
          children: [
            avatar,
            const SizedBox(width: 18),
            Expanded(child: who),
            const SizedBox(width: 12),
            photo,
          ],
        );
      },
    );

    final suggestions = nameSuggestions(t, settings.firstName, settings.lastName);
    final displayName = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TeacherTextField(
          field: TeacherField.displayName,
          label: tp.displayName,
          value: teacher.displayName,
          hint: fullName,
          help: tp.displayNameHelp,
          validate: (v) => validateDisplayName(t, v),
          apply: (s, v) => s.copyWith(teacher: s.teacher.copyWith(displayName: v)),
        ),
        if (suggestions.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final name in suggestions)
                  TkChoiceChip(
                    label: name,
                    selected: name == teacher.displayName,
                    onTap: () => cubit.save(TeacherField.displayName, settings.copyWith(teacher: teacher.copyWith(displayName: name))),
                  ),
              ],
            ),
          ),
      ],
    );

    final language = TeacherSelect(
      field: TeacherField.language,
      label: tp.language,
      value: teacherLanguageFor(settings.language).code,
      choices: [for (final l in teacherLanguages) l.code],
      display: (code) {
        final l = teacherLanguageFor(code);
        return l.native(t) == l.english(t) ? l.native(t) : '${l.native(t)} · ${l.english(t)}';
      },
      apply: (s, v) => s.copyWith(language: v),
      // The app speaks the language at once; the choice then saves with the rest of the settings.
      onPicked: (code) => AppLanguage.choose(teacherLanguageFor(code).locale),
    );

    final cells = <Widget>[
      displayName,
      language,
      TeacherTextField(
        field: TeacherField.firstName,
        label: tp.firstName,
        value: settings.firstName,
        validate: (v) => validateFirstName(t, v),
        apply: (s, v) => s.copyWith(firstName: v),
      ),
      TeacherTextField(
        field: TeacherField.lastName,
        label: tp.lastName,
        value: settings.lastName,
        validate: (v) => validateLastName(t, v),
        apply: (s, v) => s.copyWith(lastName: v),
      ),
      TeacherTextField(
        field: TeacherField.phone,
        label: tp.phone,
        value: settings.phone,
        icon: LucideIcons.phone,
        keyboardType: TextInputType.phone,
        validate: (v) => validatePhone(t, v),
        apply: (s, v) => s.copyWith(phone: v),
      ),
      TkTextField(
        label: tp.email,
        controller: TextEditingController(text: email ?? ''),
        icon: LucideIcons.mail,
        help: tp.emailHelp,
        enabled: false,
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
              final two = c.maxWidth >= 560;
              if (!two) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [for (final w in cells) Padding(padding: const EdgeInsets.only(bottom: 12), child: w)],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < cells.length; i += 2)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: cells[i]),
                          const SizedBox(width: 12),
                          Expanded(child: i + 1 < cells.length ? cells[i + 1] : const SizedBox.shrink()),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
          TeacherTextField(
            field: TeacherField.bio,
            label: tp.bio,
            value: teacher.bio,
            hint: tp.bioHint,
            maxLines: 3,
            minLines: 2,
            validate: (v) => validateBio(t, v),
            apply: (s, v) => s.copyWith(teacher: s.teacher.copyWith(bio: v)),
          ),
        ],
      ),
    );
  }
}
