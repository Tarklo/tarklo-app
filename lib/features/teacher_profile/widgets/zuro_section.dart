import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../teacher_profile_fields.dart';
import 'teacher_parts.dart';

/// Zuro: how it talks and what it gets ready. Read back before every change is shown and locked
/// on; the rest save on their own.
class TeacherZuroSection extends StatelessWidget {
  const TeacherZuroSection({super.key, required this.settings});

  final UserSettings settings;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final tz = context.t.teacherProfile.zuro;
    final z = settings.teacher.zuro;

    TeacherToggle toggle(TeacherField field, String title, String help, bool value, TeacherZuroSettings Function(TeacherZuroSettings z, bool v) change) => TeacherToggle(
      field: field,
      title: title,
      help: help,
      value: value,
      apply: (s, v) => s.copyWith(teacher: s.teacher.copyWith(zuro: change(s.teacher.zuro, v))),
    );

    return SectionBox(
      title: tz.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(18)),
            child: Row(
              children: [
                const ZuroMascot(size: 52),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tz.introTitle,
                        style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.marigoldInk),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        tz.introBody,
                        style: TkType.sans(fontSize: 13.5, color: tk.ink).copyWith(height: 19 / 13.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          TeacherSegmented<ZuroLanguage>(
            field: TeacherField.zuroLanguage,
            title: tz.language,
            help: tz.languageHelp,
            first: true,
            value: z.language,
            choices: [(ZuroLanguage.en, tz.langEn), (ZuroLanguage.hinglish, tz.langHinglish), (ZuroLanguage.hi, tz.langHi)],
            onPick: (cubit, v) => cubit.save(
              TeacherField.zuroLanguage,
              settings.copyWith(
                teacher: settings.teacher.copyWith(zuro: z.copyWith(language: v)),
              ),
            ),
          ),
          // Always on: Zuro never writes without saying what it will do and waiting for a yes.
          TeacherToggle(title: tz.readBack, help: tz.readBackHelp, value: true, locked: true, apply: (s, v) => s),
          toggle(TeacherField.zuroDraftMarks, tz.draftMarks, tz.draftMarksHelp, z.draftMarks, (z, v) => z.copyWith(draftMarks: v)),
          toggle(TeacherField.zuroGroupDoubts, tz.groupDoubts, tz.groupDoubtsHelp, z.groupDoubts, (z, v) => z.copyWith(groupDoubts: v)),
          toggle(TeacherField.zuroReadDocuments, tz.readDocs, tz.readDocsHelp, z.readDocuments, (z, v) => z.copyWith(readDocuments: v)),
          TeacherSegmented<ZuroVoiceSpeed>(
            field: TeacherField.zuroVoiceSpeed,
            title: tz.voiceSpeed,
            help: tz.voiceSpeedHelp,
            value: z.voiceSpeed,
            choices: [(ZuroVoiceSpeed.slower, tz.slower), (ZuroVoiceSpeed.normal, tz.normal), (ZuroVoiceSpeed.faster, tz.faster)],
            onPick: (cubit, v) => cubit.save(
              TeacherField.zuroVoiceSpeed,
              settings.copyWith(
                teacher: settings.teacher.copyWith(zuro: z.copyWith(voiceSpeed: v)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
