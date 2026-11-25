import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../models/students.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AssignmentReportPopupDesktop extends StatelessWidget {
  final Student student;
  final String classroomId;

  const AssignmentReportPopupDesktop({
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
                color: Tk.coralSoft,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                border: Border(bottom: BorderSide(color: Tk.rule)),
              ),
              child: Row(
                children: [
                  // Assignment Icon
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Tk.coralSoft,
                    child: Icon(
                      LucideIcons.fileText,
                      size: 32,
                      color: Tk.coralInk,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Assignment Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Physics Assignment #1 - Assignment Report',
                          style: GoogleFonts.bricolageGrotesque(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Tk.ink,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Student: ${student.name} • Roll No: ${student.rollNo}',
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
                    // Assignment Overview Section
                    _buildAssignmentOverviewSection(),
                    const SizedBox(height: 32),

                    // Question-wise Performance Section
                    _buildQuestionWisePerformanceSection(),
                    const SizedBox(height: 32),

                    // Performance Analysis Section
                    _buildPerformanceAnalysisSection(),
                    const SizedBox(height: 32),

                    // Recommendations Section
                    _buildRecommendationsSection(),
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
                      backgroundColor: Tk.coralInk,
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

  Widget _buildAssignmentOverviewSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Assignment Overview',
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
              Row(
                children: [
                  Expanded(
                    child: _buildOverviewCard(
                      title: 'Total Score',
                      value: '85/100',
                      subtitle: '85% - Grade A',
                      icon: LucideIcons.star,
                      color: Tk.mintInk,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildOverviewCard(
                      title: 'Time Taken',
                      value: '45 min',
                      subtitle: 'Out of 60 min',
                      icon: LucideIcons.timer,
                      color: Tk.cobalt,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildOverviewCard(
                      title: 'Submission Date',
                      value: 'Jan 15',
                      subtitle: '2025 at 2:30 PM',
                      icon: LucideIcons.calendar,
                      color: Tk.cobalt,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildOverviewCard(
                      title: 'Class Rank',
                      value: '#3',
                      subtitle: 'Out of 45 students',
                      icon: LucideIcons.trophy,
                      color: Tk.coralInk,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuestionWisePerformanceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Question-wise Performance',
          style: GoogleFonts.lexend(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Tk.ink,
          ),
        ),
        const SizedBox(height: 16),

        // MCQ Section
        _buildQuestionTypeSection(
          'Multiple Choice Questions (MCQ)',
          '8/10 Correct',
          Tk.cobalt,
          [
            _buildQuestionRow(
              'Q1',
              'Newton\'s First Law',
              'Correct',
              '5/5',
              Tk.mintInk,
            ),
            _buildQuestionRow(
              'Q2',
              'Force and Acceleration',
              'Correct',
              '5/5',
              Tk.mintInk,
            ),
            _buildQuestionRow(
              'Q3',
              'Momentum Conservation',
              'Wrong',
              '0/5',
              Tk.danger,
            ),
            _buildQuestionRow(
              'Q4',
              'Work and Energy',
              'Correct',
              '5/5',
              Tk.mintInk,
            ),
            _buildQuestionRow(
              'Q5',
              'Gravitational Force',
              'Wrong',
              '0/5',
              Tk.danger,
            ),
          ],
        ),
        const SizedBox(height: 20),

        // MSQ Section
        _buildQuestionTypeSection(
          'Multiple Select Questions (MSQ)',
          '2/3 Correct',
          Tk.mintInk,
          [
            _buildQuestionRow(
              'Q6',
              'Types of Forces',
              'Partial',
              '3/5',
              Tk.coralInk,
            ),
            _buildQuestionRow(
              'Q7',
              'Energy Conservation',
              'Correct',
              '5/5',
              Tk.mintInk,
            ),
            _buildQuestionRow(
              'Q8',
              'Motion in 2D',
              'Correct',
              '5/5',
              Tk.mintInk,
            ),
          ],
        ),
        const SizedBox(height: 20),

        // NAT Section
        _buildQuestionTypeSection(
          'Numerical Answer Type (NAT)',
          '2/2 Correct',
          Tk.coralInk,
          [
            _buildQuestionRow(
              'Q9',
              'Calculate Velocity',
              'Correct',
              '10/10',
              Tk.mintInk,
            ),
            _buildQuestionRow(
              'Q10',
              'Find Acceleration',
              'Correct',
              '10/10',
              Tk.mintInk,
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Subjective Section
        _buildQuestionTypeSection(
          'Subjective Questions',
          '1/2 Questions',
          Tk.cobalt,
          [
            _buildQuestionRow(
              'Q11',
              'Explain Newton\'s Laws',
              'Good',
              '7/10',
              Tk.mintInk,
            ),
            _buildQuestionRow(
              'Q12',
              'Derive Kinematic Equation',
              'Needs Improvement',
              '3/10',
              Tk.coralInk,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPerformanceAnalysisSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Performance Analysis',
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
              child: _buildAnalysisCard(
                'Strengths',
                [
                  'Strong understanding of basic concepts',
                  'Excellent numerical problem solving',
                  'Good application of formulas',
                  'Clear explanation in subjective answers',
                ],
                Tk.mintInk,
                LucideIcons.star,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildAnalysisCard(
                'Areas for Improvement',
                [
                  'Concept of momentum needs practice',
                  'Multiple select questions accuracy',
                  'Mathematical derivations',
                  'Time management in complex problems',
                ],
                Tk.coralInk,
                LucideIcons.trendingUp,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRecommendationsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recommendations',
          style: GoogleFonts.lexend(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Tk.ink,
          ),
        ),
        const SizedBox(height: 16),
        _buildAnalysisCard(
          'Next Steps',
          [
            'Review momentum conservation principles with examples',
            'Practice more multiple select questions',
            'Focus on mathematical derivation techniques',
            'Work on step-by-step problem solving approach',
            'Schedule regular practice sessions for weak areas',
          ],
          Tk.cobalt,
          LucideIcons.lightbulb,
        ),
      ],
    );
  }

  Widget _buildOverviewCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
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
                child: Icon(icon, color: color, size: 20),
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.lexend(fontSize: 12, color: Tk.inkMuted),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.lexend(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Tk.ink,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: GoogleFonts.lexend(fontSize: 11, color: Tk.inkMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionTypeSection(
    String title,
    String summary,
    Color color,
    List<Widget> questions,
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
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(LucideIcons.fileQuestionMark, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.lexend(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Tk.ink,
                      ),
                    ),
                    Text(
                      summary,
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
          const SizedBox(height: 16),
          ...questions,
        ],
      ),
    );
  }

  Widget _buildQuestionRow(
    String questionNo,
    String question,
    String status,
    String score,
    Color statusColor,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Tk.paperSunk,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                questionNo,
                style: GoogleFonts.lexend(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              question,
              style: GoogleFonts.lexend(fontSize: 14, color: Tk.inkMuted),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              status,
              style: GoogleFonts.lexend(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: statusColor,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            score,
            style: GoogleFonts.lexend(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: statusColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisCard(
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
