import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../../blocs/student/student_bloc.dart';
import '../../../../models/students.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class StudentSelectionDialogMobile extends StatefulWidget {
  final void Function(Student)? onStudentSelected;

  const StudentSelectionDialogMobile({super.key, this.onStudentSelected});

  @override
  State<StudentSelectionDialogMobile> createState() => _StudentSelectionDialogMobileState();
}

class _StudentSelectionDialogMobileState extends State<StudentSelectionDialogMobile> {
  @override
  void initState() {
    super.initState();
    context.read<StudentBloc>().add(InitializeStudentPaging(extended: false));
  }

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Select Student',
            style: GoogleFonts.lexend(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          leading: IconButton(
            icon: const Icon(LucideIcons.x),
            onPressed: () => context.pop(),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<StudentBloc, StudentState>(
            builder: (context, state) {
              if (state is StudentOriginalSuccess) {
                return PagedListView<int, Student>(
                  state: state.pagingState,
                  fetchNextPage: () {
                    context.read<StudentBloc>().add(FetchNextStudentPage());
                  },
                  builderDelegate: PagedChildBuilderDelegate<Student>(
                    itemBuilder: (context, student, index) => Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Tk.mintSoft,
                          child: Text(
                            student.name.isNotEmpty ? student.name[0].toUpperCase() : 'S',
                            style: GoogleFonts.lexend(
                              fontWeight: FontWeight.w600,
                              color: Tk.mintInk,
                            ),
                          ),
                        ),
                        title: Text(
                          student.name,
                          style: GoogleFonts.lexend(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              student.email,
                              style: GoogleFonts.lexend(
                                fontSize: 14,
                                color: Tk.inkMuted,
                              ),
                            ),
                            if (student.rollNo != null)
                              Text(
                                'Roll No: ${student.rollNo}',
                                style: GoogleFonts.lexend(
                                  fontSize: 12,
                                  color: Tk.inkMuted,
                                ),
                              ),
                          ],
                        ),
                        trailing: const Icon(LucideIcons.chevronRight),
                        onTap: () {
                          if (widget.onStudentSelected != null) {
                            widget.onStudentSelected!(student);
                          }
                          context.pop(student);
                        },
                      ),
                    ),
                    noItemsFoundIndicatorBuilder: (context) => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            LucideIcons.graduationCap,
                            size: 64,
                            color: Tk.ruleStrong,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No students found',
                            style: GoogleFonts.lexend(
                              fontSize: 16,
                              color: Tk.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    firstPageErrorIndicatorBuilder: (context) => Center(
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
                            'Error loading students',
                            style: GoogleFonts.lexend(
                              fontSize: 16,
                              color: Tk.danger,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              } else if (state is StudentFailure) {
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
                        'Failed to load students',
                        style: GoogleFonts.lexend(
                          fontSize: 16,
                          color: Tk.danger,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }
}
