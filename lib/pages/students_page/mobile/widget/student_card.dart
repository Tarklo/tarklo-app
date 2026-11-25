import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:tarklo/models/students.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class StudentCardMobile extends StatelessWidget {
  final Student student;
  final int index;
  final String? classroomId;

  const StudentCardMobile({
    super.key,
    required this.student,
    required this.index,
    this.classroomId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (classroomId != null) {
          context.go('/teacher-dashboard/classrooms/$classroomId/students/${student.id}');
        }
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.primaries[index % Colors.primaries.length][400],
                child: Text(
                  student.name.isNotEmpty ? student.name[0].toUpperCase() : 'S',
                  style: GoogleFonts.lexend(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.name,
                      style: GoogleFonts.lexend(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Roll No: ${student.rollNo}',
                      style: GoogleFonts.lexend(
                        fontSize: 14,
                        color: Tk.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      student.email,
                      style: GoogleFonts.lexend(
                        fontSize: 14,
                        color: Tk.inkMuted,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    if (student.isActive != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: student.isActive! ? Tk.mintSoft : Tk.dangerSoft,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          student.isActive! ? 'Active' : 'Inactive',
                          style: GoogleFonts.lexend(
                            fontSize: 12,
                            color: student.isActive! ? Tk.mintInk : Tk.danger,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const Icon(LucideIcons.chevronRight, color: Tk.inkMuted),
            ],
          ),
        ),
      ),
    );
  }
}
