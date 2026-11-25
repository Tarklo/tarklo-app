import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../../models/assignments.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AssignmentTileMobile extends StatelessWidget {
  final Assignment assignment;

  const AssignmentTileMobile({super.key, required this.assignment});

  @override
  Widget build(BuildContext context) {
    final dueDate = DateFormat('MMM dd, yyyy').format(assignment.dueDate);
    final isOverdue = assignment.dueDate.isBefore(DateTime.now());
    final isDueSoon =
        assignment.dueDate.difference(DateTime.now()).inDays <= 3 && !isOverdue;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        elevation: 2,
        shadowColor: Tk.inkMuted.withValues(alpha: 0.1),
        child: InkWell(
          onTap: () {
            context.go('/teacher-dashboard/assignments/${assignment.id}');
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            assignment.title,
                            style: GoogleFonts.lexend(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Tk.ink,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            assignment.body,
                            style: GoogleFonts.lexend(
                              fontSize: 14,
                              color: Tk.inkMuted,
                              height: 1.4,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Status Indicator
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor().withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _getStatusText(),
                        style: GoogleFonts.lexend(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: _getStatusColor(),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Bottom Row with Details
                Row(
                  children: [
                    // Due Date
                    Row(
                      children: [
                        Icon(
                          LucideIcons.clock,
                          size: 16,
                          color: isOverdue
                              ? Tk.danger
                              : (isDueSoon
                                    ? Tk.coralInk
                                    : Tk.inkMuted),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Due $dueDate',
                          style: GoogleFonts.lexend(
                            fontSize: 12,
                            color: isOverdue
                                ? Tk.danger
                                : (isDueSoon
                                      ? Tk.coralInk
                                      : Tk.inkMuted),
                            fontWeight: isOverdue || isDueSoon
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Points
                    Row(
                      children: [
                        Icon(LucideIcons.star, size: 16, color: Tk.marigoldInk),
                        const SizedBox(width: 4),
                        Text(
                          '${assignment.points} pts',
                          style: GoogleFonts.lexend(
                            fontSize: 12,
                            color: Tk.inkMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(width: 8),

                    // Arrow Icon
                    Icon(
                      LucideIcons.chevronRight,
                      size: 14,
                      color: Tk.ruleStrong,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor() {
    final now = DateTime.now();
    final daysUntilDue = assignment.dueDate.difference(now).inDays;

    if (assignment.dueDate.isBefore(now)) {
      return Tk.danger;
    } else if (daysUntilDue <= 3) {
      return Tk.coralInk;
    } else {
      return Tk.mintInk;
    }
  }

  String _getStatusText() {
    final now = DateTime.now();
    final daysUntilDue = assignment.dueDate.difference(now).inDays;

    if (assignment.dueDate.isBefore(now)) {
      return 'OVERDUE';
    } else if (daysUntilDue == 0) {
      return 'DUE TODAY';
    } else if (daysUntilDue <= 3) {
      return 'DUE SOON';
    } else {
      return 'ACTIVE';
    }
  }
}
