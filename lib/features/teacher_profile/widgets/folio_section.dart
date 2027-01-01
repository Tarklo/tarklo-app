import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../teacher_profile_fields.dart';
import 'teacher_parts.dart';

/// Folio: how it talks and what it gets ready. Read back before every change is shown and locked
/// on; the rest save on their own.
class TeacherFolioSection extends StatelessWidget {
  const TeacherFolioSection({super.key, required this.settings});

  final UserSettings settings;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final tz = context.t.teacherProfile.folio;
    final z = settings.teacher.folio;

    TeacherToggle toggle(TeacherField field, String title, String help, bool value, TeacherFolioSettings Function(TeacherFolioSettings z, bool v) change) => TeacherToggle(
      field: field,
      title: title,
      help: help,
      value: value,
      apply: (s, v) => s.copyWith(teacher: s.teacher.copyWith(folio: change(s.teacher.folio, v))),
    );

    return SectionBox(
      title: tz.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: tk.folioSoft, borderRadius: BorderRadius.circular(18)),
            child: Row(
              children: [
                const FolioMascot(size: 52),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tz.introTitle,
                        style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.folioInk),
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
          TeacherSegmented<FolioLanguage>(
            field: TeacherField.folioLanguage,
            title: tz.language,
            help: tz.languageHelp,
            first: true,
            value: z.language,
            choices: [(FolioLanguage.en, tz.langEn), (FolioLanguage.hinglish, tz.langHinglish), (FolioLanguage.hi, tz.langHi)],
            onPick: (cubit, v) => cubit.save(
              TeacherField.folioLanguage,
              settings.copyWith(
                teacher: settings.teacher.copyWith(folio: z.copyWith(language: v)),
              ),
            ),
          ),
          // Always on: Folio never writes without saying what it will do and waiting for a yes.
          TeacherToggle(title: tz.readBack, help: tz.readBackHelp, value: true, locked: true, apply: (s, v) => s),
          toggle(TeacherField.folioDraftMarks, tz.draftMarks, tz.draftMarksHelp, z.draftMarks, (z, v) => z.copyWith(draftMarks: v)),
          toggle(TeacherField.folioGroupDoubts, tz.groupDoubts, tz.groupDoubtsHelp, z.groupDoubts, (z, v) => z.copyWith(groupDoubts: v)),
          toggle(TeacherField.folioReadDocuments, tz.readDocs, tz.readDocsHelp, z.readDocuments, (z, v) => z.copyWith(readDocuments: v)),
          TeacherSegmented<FolioVoiceSpeed>(
            field: TeacherField.folioVoiceSpeed,
            title: tz.voiceSpeed,
            help: tz.voiceSpeedHelp,
            value: z.voiceSpeed,
            choices: [(FolioVoiceSpeed.slower, tz.slower), (FolioVoiceSpeed.normal, tz.normal), (FolioVoiceSpeed.faster, tz.faster)],
            onPick: (cubit, v) => cubit.save(
              TeacherField.folioVoiceSpeed,
              settings.copyWith(
                teacher: settings.teacher.copyWith(folio: z.copyWith(voiceSpeed: v)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
