import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../models/students.dart';
import 'student_report_popup.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class PerformanceReportsSection extends StatelessWidget {
  final Student student;
  final String classroomId;

  const PerformanceReportsSection({
    super.key,
    required this.student,
    required this.classroomId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tk.paperSunk,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Tk.cobaltSoft,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Text(
              'Performance Reports',
              style: GoogleFonts.bricolageGrotesque(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Tk.cobaltStrong,
              ),
            ),
          ),
          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Overall Performance Card
                    _buildPerformanceCard(
                      title: 'Overall Score',
                      value: '85%',
                      subtitle: 'Excellent Performance',
                      color: Tk.mintInk,
                      icon: LucideIcons.trendingUp,
                    ),
                    const SizedBox(height: 16),
                    // Assignments Completed
                    _buildPerformanceCard(
                      title: 'Assignments Completed',
                      value: '12/15',
                      subtitle: '3 pending assignments',
                      color: Tk.coralInk,
                      icon: LucideIcons.clipboardCheck,
                    ),
                    const SizedBox(height: 16),
                    // Average Score
                    _buildPerformanceCard(
                      title: 'Average Score',
                      value: '78/100',
                      subtitle: 'Above class average',
                      color: Tk.cobalt,
                      icon: LucideIcons.chartColumn,
                    ),
                    const SizedBox(height: 24),
                    // View/Export Buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => StudentReportPopupDesktop(
                                  student: student,
                                  classroomId: classroomId,
                                ),
                              );
                            },
                            icon: const Icon(LucideIcons.eye),
                            label: Text(
                              'View',
                              style: GoogleFonts.lexend(fontSize: 14),
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              // TODO: Implement export report
                            },
                            icon: const Icon(LucideIcons.download),
                            label: Text(
                              'Export',
                              style: GoogleFonts.lexend(fontSize: 14),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Tk.cobalt,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceCard({
    required String title,
    required String value,
    required String subtitle,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Tk.rule),
        boxShadow: [
          BoxShadow(
            color: Tk.inkMuted.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.lexend(
                    fontSize: 14,
                    color: Tk.inkMuted,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.lexend(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Tk.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    color: Tk.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
