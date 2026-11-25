import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../blocs/assignment/assignment_bloc.dart';
import '../../../../models/assignments.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AssignmentSelectionDialogMobile extends StatefulWidget {
  final void Function(Assignment)? onAssignmentSelected;
  final String teacherId =
      '0692d515-1621-44ea-85e7-a41335858ee2'; // TODO: Replace with actual teacher ID

  const AssignmentSelectionDialogMobile({super.key, this.onAssignmentSelected});

  @override
  State<AssignmentSelectionDialogMobile> createState() =>
      _AssignmentSelectionDialogMobileState();
}

class _AssignmentSelectionDialogMobileState
    extends State<AssignmentSelectionDialogMobile> {
  @override
  void initState() {
    super.initState();
    context.read<AssignmentBloc>().add(
      InitializeAssignmentPaging(extended: false, teacherId: widget.teacherId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Select Assignment',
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
          child: BlocBuilder<AssignmentBloc, AssignmentState>(
            builder: (context, state) {
              if (state is AssignmentOriginalSuccess) {
                return PagedListView<int, Assignment>(
                  state: state.pagingState,
                  fetchNextPage: () {
                    context.read<AssignmentBloc>().add(
                      FetchNextAssignmentPage(teacherId: widget.teacherId),
                    );
                  },
                  builderDelegate: PagedChildBuilderDelegate<Assignment>(
                    itemBuilder: (context, assignment, index) => Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Tk.coralSoft,
                          child: Icon(
                            LucideIcons.fileText,
                            color: Tk.coralInk,
                          ),
                        ),
                        title: Text(
                          assignment.title,
                          style: GoogleFonts.lexend(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(
                          assignment.body,
                          style: GoogleFonts.lexend(
                            fontSize: 14,
                            color: Tk.inkMuted,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: const Icon(LucideIcons.chevronRight),
                        onTap: () {
                          if (widget.onAssignmentSelected != null) {
                            widget.onAssignmentSelected!(assignment);
                          }
                          context.pop(assignment);
                        },
                      ),
                    ),
                    noItemsFoundIndicatorBuilder: (context) => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            LucideIcons.fileText,
                            size: 64,
                            color: Tk.ruleStrong,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No assignments found',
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
                            'Error loading assignments',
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
              } else if (state is AssignmentFailure) {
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
                        'Failed to load assignments',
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
