import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../../models/assignments.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AssignmentTileDesktop extends StatelessWidget {
  final Assignment assignment;

  const AssignmentTileDesktop({super.key, required this.assignment});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: FilledButton.tonal(
        onPressed: () {
          context.go('/teacher-dashboard/assignments/${assignment.id}');
        },
        style: FilledButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          assignment.title,
                          style: GoogleFonts.lexend(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          assignment.body,
                          style: GoogleFonts.lexend(fontSize: 14, color: Tk.inkMuted),
                        ),
                      ],
                    ),
                  ),
                  // Action buttons could go here in future
                  Icon(
                    LucideIcons.chevronRight,
                    size: 16,
                    color: Tk.ruleStrong,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(LucideIcons.calendar, size: 16, color: Tk.danger),
                  const SizedBox(width: 6),
                  Text(
                    "Due: ${DateFormat('dd-MM-yyyy').format(assignment.dueDate)}",
                    style: GoogleFonts.lexend(fontSize: 13, color: Tk.danger),
                  ),
                  const Spacer(),
                  Icon(LucideIcons.star, size: 16, color: Tk.coralInk),
                  const SizedBox(width: 4),
                  Text(
                    "${assignment.points} pts",
                    style: GoogleFonts.lexend(fontSize: 13, color: Tk.ink),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
