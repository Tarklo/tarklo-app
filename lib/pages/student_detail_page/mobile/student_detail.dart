import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../blocs/student/student_bloc.dart';
import '../../../models/students.dart';
import 'widgets/performance_reports_section.dart';
import 'widgets/assignment_reports_section.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class StudentDetailPageMobile extends StatefulWidget {
  final String studentId;
  final String classroomId;

  const StudentDetailPageMobile({
    super.key,
    required this.studentId,
    required this.classroomId,
  });

  @override
  State<StudentDetailPageMobile> createState() => _StudentDetailPageMobileState();
}

class _StudentDetailPageMobileState extends State<StudentDetailPageMobile> {
  Student? _student;

  @override
  void initState() {
    super.initState();
    // Fetch student details
    context.read<StudentBloc>().add(FetchStudentById(id: widget.studentId, extended: false));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (result, object) {
        // Reinitialize student paging when navigating back to students list
        context.read<StudentBloc>().add(
          InitializeStudentPaging(extended: false, classIds: widget.classroomId),
        );
      },
      child: Scaffold(
        backgroundColor: Tk.paper,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: BlocListener<StudentBloc, StudentState>(
          listener: (context, state) {
            if (state is StudentSingleOriginalSuccess) {
              setState(() {
                _student = state.student;
              });
            }
          },
          child: Text(
            _student != null ? _student!.name : 'Loading...',
            style: GoogleFonts.lexend(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Tk.ink,
            ),
          ),
        ),
      ),
      body: BlocBuilder<StudentBloc, StudentState>(
        builder: (context, state) {
          if (state is StudentSingleOriginalSuccess) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Performance Reports Section
                  PerformanceReportsSectionMobile(
                    student: state.student,
                    classroomId: widget.classroomId,
                  ),
                  const SizedBox(height: 24),
                  // Assignment Reports Section
                  AssignmentReportsSectionMobile(
                    student: state.student,
                    classroomId: widget.classroomId,
                  ),
                ],
              ),
            );
          } else if (state is StudentSingleFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    LucideIcons.circleAlert,
                    size: 64,
                    color: Tk.danger,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Failed to load student details',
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
                ],
              ),
            );
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        },
      ),
      ),
    );
  }
}
