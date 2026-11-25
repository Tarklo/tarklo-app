import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../dto/agents/assignment_generator_response.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AssignmentGeneratorTileMobile extends StatelessWidget {
  final AssignmentGeneratorResponse response;

  const AssignmentGeneratorTileMobile({super.key, required this.response});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            response.title,
            style: GoogleFonts.lexend(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          
          Text(
            response.body,
            style: GoogleFonts.lexend(
              fontSize: 14,
              color: Tk.inkMuted,
            ),
          ),
          const SizedBox(height: 12),
          
          // Question counts in a compact grid
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildCountChip('MCQ', response.mcqCount, Tk.cobalt),
              _buildCountChip('NAT', response.natCount, Tk.mintInk),
              _buildCountChip('MSQ', response.msqCount, Tk.coralInk),
              _buildCountChip('Subjective', response.subjectiveCount, Tk.cobalt),
            ],
          ),
          const SizedBox(height: 16),
          
          // Action button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                context.go('/teacher-dashboard/assignments/');
              },
              icon: const Icon(LucideIcons.fileText, size: 18),
              label: Text(
                'View Assignments',
                style: GoogleFonts.lexend(fontSize: 14),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Tk.cobaltSoft,
                foregroundColor: Tk.cobaltStrong,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountChip(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: GoogleFonts.lexend(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            count.toString(),
            style: GoogleFonts.lexend(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
