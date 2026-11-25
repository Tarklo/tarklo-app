import 'dart:io';

import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:tarklo/lib.dart';
import 'package:tarklo/models/extended/assignment_extended.dart';

import '../../../blocs/assignment/assignment_bloc.dart';
import '../../../services/assignment_export_service.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AssignmentDetailPageMobile extends StatefulWidget {
  final String assignmentId;

  const AssignmentDetailPageMobile({super.key, required this.assignmentId});

  @override
  State<AssignmentDetailPageMobile> createState() =>
      _AssignmentDetailPageMobileState();
}

class _AssignmentDetailPageMobileState
    extends State<AssignmentDetailPageMobile> {
  final String _teacherId = '0692d515-1621-44ea-85e7-a41335858ee2';

  @override
  void initState() {
    context.read<AssignmentBloc>().add(
      FetchAssignmentById(id: widget.assignmentId, extended: true),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (result, _) {
        if (result) {
          context.read<AssignmentBloc>().add(
            InitializeAssignmentPaging(extended: false, teacherId: _teacherId),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Tk.paperSunk,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: Text(
            'Assignment Details',
            style: GoogleFonts.lexend(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Tk.ink,
            ),
          ),
          actions: [
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'export') {
                  final state = context.read<AssignmentBloc>().state;
                  if (state is AssignmentSingleExtendedSuccess) {
                    _exportAssignment(context, state.assignment);
                  }
                }
              },
              itemBuilder: (BuildContext context) => [
                PopupMenuItem<String>(
                  value: 'export',
                  child: Row(
                    children: [
                      const Icon(LucideIcons.download, size: 20),
                      const SizedBox(width: 8),
                      Text('Export', style: GoogleFonts.lexend()),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        body: BlocBuilder<AssignmentBloc, AssignmentState>(
          builder: (context, state) {
            if (state is AssignmentSingleExtendedSuccess) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Assignment Header
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Tk.inkMuted.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            state.assignment.title,
                            style: GoogleFonts.bricolageGrotesque(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Tk.ink,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.assignment.body,
                            style: GoogleFonts.lexend(
                              fontSize: 16,
                              color: Tk.inkMuted,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Tk.dangerSoft,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Tk.dangerSoft),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  LucideIcons.clock,
                                  size: 16,
                                  color: Tk.danger,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  "Due: ${DateFormat('dd-MM-yyyy').format(state.assignment.dueDate)}",
                                  style: GoogleFonts.lexend(
                                    fontSize: 14,
                                    color: Tk.danger,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Questions Sections
                    if (state.assignment.mcqs != null &&
                        state.assignment.mcqs!.isNotEmpty)
                      _buildQuestionSection(
                        title: "Multiple Choice Questions",
                        description: "Choose the correct option",
                        backgroundColor: Tk.cobalt,
                        children: state.assignment.mcqs!
                            .map((q) => _buildMobileMCQTile(q))
                            .toList(),
                      ),
                    if (state.assignment.msqs != null &&
                        state.assignment.msqs!.isNotEmpty)
                      _buildQuestionSection(
                        title: "Multiple Select Questions",
                        description: "Select all correct options",
                        backgroundColor: Tk.mintInk,
                        children: state.assignment.msqs!
                            .map((q) => _buildMobileMSQTile(q))
                            .toList(),
                      ),
                    if (state.assignment.nats != null &&
                        state.assignment.nats!.isNotEmpty)
                      _buildQuestionSection(
                        title: "Numerical Answer Type",
                        description: "Type the numerical answer",
                        backgroundColor: Tk.coralInk,
                        children: state.assignment.nats!
                            .map((q) => _buildMobileNATTile(q))
                            .toList(),
                      ),
                    if (state.assignment.subjectives != null &&
                        state.assignment.subjectives!.isNotEmpty)
                      _buildQuestionSection(
                        title: "Subjective Questions",
                        description: "Write descriptive answers",
                        backgroundColor: Tk.cobalt,
                        children: state.assignment.subjectives!
                            .map((q) => _buildMobileSubjectiveTile(q))
                            .toList(),
                      ),

                    // Comments Section
                    if (state.assignment.comments != null &&
                        state.assignment.comments!.isNotEmpty)
                      _buildQuestionSection(
                        title: "Comments",
                        description: "Remarks and feedback",
                        backgroundColor: Tk.inkMuted,
                        children: state.assignment.comments!.map((comment) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Tk.paperSunk,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Tk.rule),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Tk.ruleStrong,
                                  child: const Icon(
                                    LucideIcons.userRound,
                                    size: 14,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    comment.commentBody,
                                    style: GoogleFonts.lexend(fontSize: 14),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                  ],
                ),
              );
            } else if (state is AssignmentSingleFailure) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(LucideIcons.circleAlert, size: 64, color: Tk.danger),
                    const SizedBox(height: 16),
                    Text(
                      'Failed to load assignment',
                      style: GoogleFonts.lexend(
                        fontSize: 18,
                        color: Tk.danger,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.error.toString(),
                      style: GoogleFonts.lexend(
                        fontSize: 14,
                        color: Tk.inkMuted,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<AssignmentBloc>().add(
                          FetchAssignmentById(
                            id: widget.assignmentId,
                            extended: true,
                          ),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }

  Future<void> _exportAssignment(
    BuildContext context,
    AssignmentExtended assignment,
  ) async {
    // Show export options dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Export Assignment', style: GoogleFonts.lexend()),
        content: Text('Choose export format:', style: GoogleFonts.lexend()),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _performExport(context, 'PDF', assignment);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(LucideIcons.fileText, color: Tk.danger),
                const SizedBox(width: 8),
                Text('PDF', style: GoogleFonts.lexend()),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _performExport(context, 'CSV', assignment);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(LucideIcons.table, color: Tk.mintInk),
                const SizedBox(width: 8),
                Text('CSV', style: GoogleFonts.lexend()),
              ],
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel', style: GoogleFonts.lexend()),
          ),
        ],
      ),
    );
  }

  Future<void> _performExport(
    BuildContext context,
    String format,
    AssignmentExtended assignment,
  ) async {
    // Capture navigator and scaffold messenger before async operations
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    try {
      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'Exporting assignment as $format...',
                  style: GoogleFonts.lexend(),
                ),
              ),
            ],
          ),
        ),
      );

      File file;
      if (format == 'PDF') {
        file = await AssignmentExportService.exportAssignmentPDF(assignment);
      } else {
        file = await AssignmentExportService.exportAssignmentCSV(assignment);
      }

      navigator.pop(); // Close loading dialog

      // Show success message with file location
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Assignment "${assignment.title}" exported as $format successfully!',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'Saved to: ${file.path}',
                style: const TextStyle(fontSize: 12),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          backgroundColor: Tk.mintInk,
          duration: const Duration(seconds: 5),
        ),
      );
    } catch (e) {
      navigator.pop(); // Close loading dialog

      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text('Failed to export assignment: $e'),
          backgroundColor: Tk.danger,
          duration: const Duration(seconds: 5),
        ),
      );
    }
  }

  Widget _buildQuestionSection({
    required String title,
    required String description,
    required List<Widget> children,
    required Color backgroundColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Tk.inkMuted.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: backgroundColor.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.lexend(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: backgroundColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.lexend(
                    fontSize: 14,
                    color: Tk.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileMCQTile(dynamic mcq) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Tk.paperSunk,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question header with type and points
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Tk.cobaltSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'MCQ',
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Tk.cobalt,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Tk.coralSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${mcq.points} pts',
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Tk.coralInk,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Question text
          Text(
            mcq.question,
            style: GoogleFonts.lexend(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Tk.ink,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),

          // Options (without revealing correct answer)
          Column(
            children: mcq.options.asMap().entries.map<Widget>((entry) {
              int index = entry.key;
              String option = entry.value;

              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Tk.rule),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Tk.rule,
                        border: Border.all(color: Tk.ruleStrong),
                      ),
                      child: Center(
                        child: Text(
                          String.fromCharCode(65 + index), // A, B, C, D
                          style: GoogleFonts.lexend(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Tk.inkMuted,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        option,
                        style: GoogleFonts.lexend(
                          fontSize: 14,
                          color: Tk.ink,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileMSQTile(dynamic msq) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Tk.paperSunk,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question header with type and points
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Tk.mintSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'MSQ',
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Tk.mintInk,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Tk.coralSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${msq.points} pts',
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Tk.coralInk,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Question text
          Text(
            msq.question,
            style: GoogleFonts.lexend(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Tk.ink,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),

          // Multiple selection note
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Tk.marigoldSoft,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Tk.marigoldSoft),
            ),
            child: Text(
              'Multiple answers possible',
              style: GoogleFonts.lexend(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Tk.marigoldInk,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Options (without revealing correct answers)
          Column(
            children: msq.options.asMap().entries.map<Widget>((entry) {
              int index = entry.key;
              String option = entry.value;

              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Tk.rule),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: Tk.rule,
                        border: Border.all(color: Tk.ruleStrong),
                      ),
                      child: Center(
                        child: Text(
                          String.fromCharCode(65 + index), // A, B, C, D
                          style: GoogleFonts.lexend(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Tk.inkMuted,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        option,
                        style: GoogleFonts.lexend(
                          fontSize: 14,
                          color: Tk.ink,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileNATTile(dynamic nat) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Tk.paperSunk,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question header with type and points
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Tk.coralSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'NAT',
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Tk.coralInk,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Tk.coralSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${nat.points} pts',
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Tk.coralInk,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Question text
          Text(
            nat.question,
            style: GoogleFonts.lexend(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Tk.ink,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),

          // Numerical input note
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Tk.cobaltSoft,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Tk.cobaltSoft),
            ),
            child: Text(
              'Enter numerical answer',
              style: GoogleFonts.lexend(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Tk.cobalt,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Answer input area (without showing solution)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Tk.rule),
            ),
            child: Row(
              children: [
                Text(
                  'Answer: ',
                  style: GoogleFonts.lexend(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Tk.inkMuted,
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 32,
                    decoration: BoxDecoration(
                      border: Border.all(color: Tk.ruleStrong),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Center(
                      child: Text(
                        '___________',
                        style: GoogleFonts.lexend(
                          fontSize: 14,
                          color: Tk.inkMuted,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileSubjectiveTile(dynamic subjective) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Tk.paperSunk,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question header with type and points
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Tk.cobaltSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Subjective',
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Tk.cobalt,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Tk.coralSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${subjective.points} pts',
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Tk.coralInk,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Question text
          Text(
            subjective.question,
            style: GoogleFonts.lexend(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Tk.ink,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),

          // Answer area (without showing ideal answer or grading criteria)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Tk.rule),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Write your answer:',
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Tk.inkMuted,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  height: 80,
                  decoration: BoxDecoration(
                    border: Border.all(color: Tk.ruleStrong),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      '...',
                      style: GoogleFonts.lexend(
                        fontSize: 14,
                        color: Tk.inkMuted,
                      ),
                    ),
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
