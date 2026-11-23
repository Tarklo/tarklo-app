import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:tarklo/models/students.dart';
import 'package:tarklo/theme/tarklo_theme.dart';

class StudentTile extends StatelessWidget {
  final Student student;
  final int index;
  final String? classroomId;

  const StudentTile({
    super.key,
    required this.student,
    required this.index,
    this.classroomId,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Tk.paperSunk,
      contentPadding: const EdgeInsets.all(12.0),
      leading: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: CircleAvatar(
          radius: 24,
          backgroundColor:
              Colors.primaries[index % Colors.primaries.length][400],
          child: Text(
            student.name.isNotEmpty ? student.name[0].toUpperCase() : 'S',
            style: GoogleFonts.lexend(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      title: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Text(
          student.name,
          style: GoogleFonts.lexend(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              'Roll No: ${student.rollNo}',
              style: GoogleFonts.lexend(fontSize: 14, color: Tk.inkMuted),
            ),
            const SizedBox(height: 2),
            Text(
              student.email,
              style: GoogleFonts.lexend(fontSize: 14, color: Tk.inkMuted),
            ),
          ],
        ),
      ),
      onTap: () {
        if (classroomId != null) {
          context.go(
            '/teacher-dashboard/classrooms/$classroomId/students/${student.id}',
          );
        }
      },
    );
  }
}
