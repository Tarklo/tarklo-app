import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../models/students.dart';
import 'student_report_popup.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class PerformanceReportsSectionMobile extends StatelessWidget {
  final Student student;
  final String classroomId;

  const PerformanceReportsSectionMobile({
    super.key,
    required this.student,
    required this.classroomId,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Tk.cobaltSoft,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Text(
              'Performance Reports',
              style: GoogleFonts.lexend(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Tk.cobaltStrong,
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(20),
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
                const SizedBox(height: 12),
                // Assignments Completed
                _buildPerformanceCard(
                  title: 'Assignments Completed',
                  value: '12/15',
                  subtitle: '3 pending assignments',
                  color: Tk.coralInk,
                  icon: LucideIcons.clipboardCheck,
                ),
                const SizedBox(height: 12),
                // Average Score
                _buildPerformanceCard(
                  title: 'Average Score',
                  value: '78/100',
                  subtitle: 'Above class average',
                  color: Tk.cobalt,
                  icon: LucideIcons.chartColumn,
                ),
                const SizedBox(height: 20),
                // View/Export Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => StudentReportPopupMobile(
                                student: student,
                                classroomId: classroomId,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(LucideIcons.eye, size: 20),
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
                        icon: const Icon(LucideIcons.download, size: 20),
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
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    color: Tk.inkMuted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.lexend(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Tk.ink,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.lexend(
                    fontSize: 11,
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
