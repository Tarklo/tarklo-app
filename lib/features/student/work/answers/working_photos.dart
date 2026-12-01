import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

/// A picked file's name and bytes.
typedef PickedFile = ({String name, Uint8List bytes});

/// Opens the file picker for a photo or PDF of the student's working. Null when cancelled.
Future<PickedFile?> pickWorkingFile() async {
  final file = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: const ['png', 'jpg', 'jpeg', 'webp', 'heic', 'pdf'],
    dialogTitle: t.student.work.answers.working.pickerTitle,
  );
  if (file == null) return null;
  return (name: file.name, bytes: await file.readAsBytes());
}

/// "Add a photo of your working" with the photos already added. Shown on questions whose working
/// policy isn't none.
class WorkingPhotos extends StatelessWidget {
  const WorkingPhotos({
    super.key,
    required this.policy,
    required this.attachments,
    required this.uploads,
    required this.teacher,
    this.busy = false,
    this.error,
    this.onAdd,
    this.onRemove,
    this.readOnly = false,
  });

  final WorkingPolicy policy;

  /// Upload ids on the answer.
  final List<int> attachments;

  /// Known uploads, for names and sizes.
  final Map<int, Upload> uploads;

  /// "Ms Iyer", or "Your teacher".
  final String teacher;
  final bool busy;
  final String? error;
  final void Function(String name, Uint8List bytes)? onAdd;
  final ValueChanged<int>? onRemove;
  final bool readOnly;

  Future<void> _pick(BuildContext context) async {
    final PickedFile? file;
    try {
      file = await pickWorkingFile();
    } catch (_) {
      onAdd?.call('', Uint8List(0));
      return;
    }
    if (file == null) return;
    onAdd?.call(file.name, file.bytes);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.answers.working;
    final help = switch (policy.policy) {
      WorkingMode.required => l.required(teacher: teacher),
      _ when policy.methodMarks > 0 => l.method(teacher: teacher),
      _ => l.optional(teacher: teacher),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (!readOnly)
              TkButton(
                label: attachments.isEmpty ? l.add : l.another,
                icon: LucideIcons.camera,
                variant: TkButtonVariant.outline,
                size: TkButtonSize.sm,
                busy: busy,
                busyLabel: l.adding,
                onPressed: onAdd == null ? null : () => _pick(context),
              ),
            for (final id in attachments) _Thumb(upload: uploads[id], onRemove: readOnly || onRemove == null ? null : () => onRemove!(id)),
            if (!readOnly && attachments.isEmpty) Text(help, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          ],
        ),
        if (error != null) ...[
          const SizedBox(height: 8),
          TkShake(
            trigger: error,
            child: Row(
              children: [
                Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(error!, style: TkType.sans(fontSize: 13, color: tk.danger)),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Bytes as "1.2 MB" or "340 KB".
String fileSize(int bytes) {
  if (bytes >= 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  if (bytes >= 1024) return '${(bytes / 1024).round()} KB';
  return '$bytes B';
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.upload, this.onRemove});

  final Upload? upload;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.answers.working;
    final u = upload;
    final name = u == null || u.name.isEmpty ? l.photo : u.name;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: TkMotion.reduced(context) ? 1 : .7, end: 1),
      duration: TkMotion.of(context, const Duration(milliseconds: 260)),
      curve: TkMotion.spring,
      builder: (context, v, child) => Transform.scale(scale: v, child: child),
      child: Container(
        padding: const EdgeInsets.fromLTRB(6, 6, 6, 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: tk.rule),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(8)),
              child: Icon(u?.isPdf == true ? LucideIcons.fileText : LucideIcons.image, size: 18, color: tk.inkMuted),
            ),
            const SizedBox(width: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 180),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TkType.sans(fontSize: 13, color: tk.ink),
                  ),
                  if (u != null && u.sizeBytes > 0) Text(fileSize(u.sizeBytes), style: TkType.mono(fontSize: 11.5, color: tk.inkMuted)),
                ],
              ),
            ),
            if (onRemove != null)
              TkIconButton(
                icon: LucideIcons.x,
                label: l.remove(name: name),
                size: 26,
                onPressed: onRemove,
              ),
          ],
        ),
      ),
    );
  }
}
