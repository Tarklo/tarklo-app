import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../models/students.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class StudentReportPopupDesktop extends StatelessWidget {
  final Student student;
  final String classroomId;

  const StudentReportPopupDesktop({
    super.key,
    required this.student,
    required this.classroomId,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(40),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.9,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Tk.ink.withValues(alpha: 0.2),
              spreadRadius: 5,
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Tk.cobaltSoft,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                border: Border(bottom: BorderSide(color: Tk.rule)),
              ),
              child: Row(
                children: [
                  // Student Avatar
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Tk.cobaltSoft,
                    child: Text(
                      student.name.isNotEmpty
                          ? student.name[0].toUpperCase()
                          : 'S',
                      style: GoogleFonts.bricolageGrotesque(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Tk.cobaltStrong,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Student Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${student.name} - Performance Report',
                          style: GoogleFonts.bricolageGrotesque(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Tk.ink,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Roll No: ${student.rollNo} • ${student.email}',
                          style: GoogleFonts.lexend(
                            fontSize: 14,
                            color: Tk.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Close Button
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(LucideIcons.x),
                    iconSize: 28,
                    color: Tk.inkMuted,
                  ),
                ],
              ),
            ),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Overall Performance Section
                    _buildOverallPerformanceSection(),
                    const SizedBox(height: 32),

                    // Subject Performance Section
                    _buildSubjectPerformanceSection(),
                    const SizedBox(height: 32),

                    // Recent Assignments Section
                    _buildRecentAssignmentsSection(),
                    const SizedBox(height: 32),

                    // Insights and Recommendations Section
                    _buildInsightsSection(),
                  ],
                ),
              ),
            ),
            // Footer Actions
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Tk.paperSunk,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                border: Border(top: BorderSide(color: Tk.rule)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {
                      // TODO: Implement print functionality
                    },
                    icon: const Icon(LucideIcons.printer),
                    label: Text('Print Report', style: GoogleFonts.lexend()),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      // TODO: Implement export functionality
                    },
                    icon: const Icon(LucideIcons.download),
                    label: Text('Export PDF', style: GoogleFonts.lexend()),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Tk.cobalt,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverallPerformanceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Overall Performance',
          style: GoogleFonts.lexend(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Tk.ink,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildPerformanceCard(
                title: 'Overall Score',
                value: '85%',
                subtitle: 'Excellent Performance',
                icon: LucideIcons.trendingUp,
                color: Tk.mintInk,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildPerformanceCard(
                title: 'Assignments Completed',
                value: '12/15',
                subtitle: '3 pending assignments',
                icon: LucideIcons.clipboardCheck,
                color: Tk.coralInk,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildPerformanceCard(
                title: 'Class Rank',
                value: '#3',
                subtitle: 'Out of 45 students',
                icon: LucideIcons.trophy,
                color: Tk.cobalt,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildPerformanceCard(
                title: 'Attendance',
                value: '92%',
                subtitle: 'Above average',
                icon: LucideIcons.calendar,
                color: Tk.cobalt,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSubjectPerformanceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Subject Performance',
          style: GoogleFonts.lexend(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Tk.ink,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Tk.paperSunk,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Tk.rule),
          ),
          child: Column(
            children: [
              _buildSubjectRow('Mathematics', 92, Tk.cobalt),
              const SizedBox(height: 12),
              _buildSubjectRow('Physics', 85, Tk.mintInk),
              const SizedBox(height: 12),
              _buildSubjectRow('Chemistry', 78, Tk.coralInk),
              const SizedBox(height: 12),
              _buildSubjectRow('Biology', 88, Tk.cobalt),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecentAssignmentsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Assignments',
          style: GoogleFonts.lexend(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Tk.ink,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Tk.paperSunk,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Tk.rule),
          ),
          child: Column(
            children: [
              _buildAssignmentRow(
                'Physics Assignment #1',
                '85/100',
                'Jan 15, 2025',
                Tk.mintInk,
              ),
              const Divider(height: 24),
              _buildAssignmentRow(
                'Math Quiz #3',
                '92/100',
                'Jan 12, 2025',
                Tk.mintInk,
              ),
              const Divider(height: 24),
              _buildAssignmentRow(
                'Chemistry Lab Report',
                '78/100',
                'Jan 10, 2025',
                Tk.mintInk,
              ),
              const Divider(height: 24),
              _buildAssignmentRow(
                'Biology Assignment #2',
                'Pending',
                'Due: Jan 20, 2025',
                Tk.coralInk,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInsightsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Insights & Recommendations',
          style: GoogleFonts.lexend(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Tk.ink,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildInsightCard(
                'Strengths',
                [
                  'Excellent problem-solving skills',
                  'Strong mathematical foundation',
                  'Consistent assignment submission',
                  'Active class participation',
                ],
                Tk.mintInk,
                LucideIcons.star,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildInsightCard(
                'Areas for Improvement',
                [
                  'Time management in exams',
                  'Physics conceptual understanding',
                  'Lab report writing skills',
                  'Group collaboration',
                ],
                Tk.coralInk,
                LucideIcons.trendingUp,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildInsightCard(
                'Recommendations',
                [
                  'Practice more physics problems',
                  'Join study groups for chemistry',
                  'Use time management techniques',
                  'Seek help during office hours',
                ],
                Tk.cobalt,
                LucideIcons.lightbulb,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPerformanceCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.lexend(fontSize: 14, color: Tk.inkMuted),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.bricolageGrotesque(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Tk.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.lexend(fontSize: 12, color: Tk.inkMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectRow(String subject, int score, Color color) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            subject,
            style: GoogleFonts.lexend(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: LinearProgressIndicator(
            value: score / 100,
            backgroundColor: Tk.rule,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
          ),
        ),
        const SizedBox(width: 16),
        Text(
          '$score%',
          style: GoogleFonts.lexend(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildAssignmentRow(
    String title,
    String score,
    String date,
    Color statusColor,
  ) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.lexend(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: GoogleFonts.lexend(
                  fontSize: 12,
                  color: Tk.inkMuted,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: statusColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            score,
            style: GoogleFonts.lexend(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: statusColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInsightCard(
    String title,
    List<String> items,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.lexend(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.only(top: 6, right: 8),
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: GoogleFonts.lexend(
                        fontSize: 14,
                        color: Tk.inkMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
