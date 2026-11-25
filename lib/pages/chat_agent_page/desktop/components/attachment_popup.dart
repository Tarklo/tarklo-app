import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_popup/flutter_popup.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tarklo/lib.dart';
import 'package:tarklo/pages/chat_agent_page/desktop/components/student_selection_dialog.dart';
import 'package:tarklo/pages/chat_agent_page/desktop/components/assignment_selection_dialog.dart';

import '../../../../models/students.dart';
import '../../../../models/assignments.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AttachmentPopUp extends StatefulWidget {
  final GlobalKey<CustomPopupState> popupKey;
  final Function(PlatformFile) onFileSelected;
  final Function(Student) onStudentSelected;
  final Function(Assignment) onAssignmentSelected;

  const AttachmentPopUp({
    super.key,
    required this.popupKey,
    required this.onFileSelected,
    required this.onStudentSelected,
    required this.onAssignmentSelected,
  });

  @override
  State<AttachmentPopUp> createState() => _AttachmentPopUpState();
}

class _AttachmentPopUpState extends State<AttachmentPopUp> {
  /// TODO - Replace with actual teacher ID
  final String teacherId = '0692d515-1621-44ea-85e7-a41335858ee2';
  Future<PlatformFile?> _pickSupportedFile() async {
    final allowedExtensions = [
      // Images
      'jpg', 'jpeg', 'png', 'webp',
      // Audio
      'wav', 'mp3', 'aiff', 'aac', 'ogg', 'flac',
      // Text
      'pdf',
    ];
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: allowedExtensions,
    );
    if (file != null) {
      final ext = file.name.contains('.') ? file.name.split('.').last.toLowerCase() : null;
      if (!allowedExtensions.contains(ext)) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Unsupported file type selected.')));
        return null;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Selected: ${file.name}')));
      return file;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return CustomPopup(
      position: PopupPosition.top,
      key: widget.popupKey,
      contentRadius: 30,
      contentPadding: const EdgeInsets.all(40),
      content: Container(
        constraints: BoxConstraints(maxHeight: 900, maxWidth: 900),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              width: 270,
              height: 270,
              child: FilledButton(
                onPressed: () async {
                  final PlatformFile? result = await _pickSupportedFile();
                  if (result == null) return;
                  widget.onFileSelected(result);
                  context.pop();
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Tk.cobaltSoft,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: Column(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(LucideIcons.copy, size: 50, color: Tk.cobaltStrong),
                    Text('File', style: GoogleFonts.bricolageGrotesque(fontSize: 36, color: Tk.cobaltStrong)),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: 270,
              height: 270,
              child: FilledButton(
                onPressed: () async {
                  context.pop();
                  final Student? result = await showDialog<Student?>(context: context, builder: (context) => const StudentSelectionDialog());
                  if (result == null) return;
                  widget.onStudentSelected(result);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Tk.mintSoft,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  minimumSize: const Size(270, 270),
                ),
                child: Column(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(LucideIcons.graduationCap, size: 50, color: Tk.mintInk),
                    Text('Student', style: GoogleFonts.bricolageGrotesque(fontSize: 36, color: Tk.mintInk)),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: 270,
              height: 270,
              child: FilledButton(
                onPressed: () async {
                  context.pop();
                  final Assignment? result = await showDialog<Assignment?>(
                    context: context,
                    builder: (context) => AssignmentSelectionDialog(
                      teacherId: teacherId,
                    ),
                  );
                  if (result == null) return;
                  widget.onAssignmentSelected(result);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Tk.coralSoft,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  minimumSize: const Size(270, 270),
                ),
                child: Column(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(LucideIcons.filePlus, size: 50, color: Tk.coralInk),
                    Text('Assignment', style: GoogleFonts.bricolageGrotesque(fontSize: 36, color: Tk.coralInk)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      child: IconButton(
        padding: const EdgeInsets.all(20.0),
        style: IconButton.styleFrom(backgroundColor: Tk.cobaltSoft, shape: CircleBorder()),
        icon: const Icon(LucideIcons.paperclip, color: Tk.cobalt),
        tooltip: 'Attach file',
        onPressed: () {
          widget.popupKey.currentState?.show();
        },
      ),
    );
  }
}
