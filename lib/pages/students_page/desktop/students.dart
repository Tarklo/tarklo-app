import 'package:auto_size_text/auto_size_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../blocs/student/student_bloc.dart';
import '../../../blocs/classroom/classroom_bloc.dart';
import '../../../models/students.dart';
import '../../../models/classroom.dart';
import 'widget/student_tile.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class StudentsPageDesktop extends StatefulWidget {
  final String classroomId;

  const StudentsPageDesktop({super.key, required this.classroomId});

  @override
  State<StudentsPageDesktop> createState() => _StudentsPageDesktopState();
}

class _StudentsPageDesktopState extends State<StudentsPageDesktop> {
  final int _pageSize = 10;
  Classroom? _classroom;
  final TextEditingController _searchController = TextEditingController();
  String _currentSearchQuery = '';
  String _currentEmailFilter = '';
  String _currentRollNoFilter = '';

  void _performSearch() {
    final query = _searchController.text.trim();
    setState(() {
      _currentSearchQuery = query;
    });

    if (query.isEmpty) {
      // Reset to original list without search
      context.read<StudentBloc>().add(
        InitializeStudentPaging(extended: false, classIds: widget.classroomId),
      );
    } else {
      // Perform search
      context.read<StudentBloc>().add(
        SearchStudents(
          searchQuery: query,
          classIds: widget.classroomId,
          extended: false,
        ),
      );
    }
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _currentSearchQuery = '';
    });
    context.read<StudentBloc>().add(
      InitializeStudentPaging(extended: false, classIds: widget.classroomId),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAdvancedFiltersDialog() {
    final emailController = TextEditingController(text: _currentEmailFilter);
    final rollNoController = TextEditingController(text: _currentRollNoFilter);

    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          width: 500,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(LucideIcons.slidersHorizontal, size: 28),
                  const SizedBox(width: 12),
                  Text(
                    'Advanced Filters',
                    style: GoogleFonts.bricolageGrotesque(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(LucideIcons.x),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Filter by Email',
                style: GoogleFonts.lexend(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: 'Enter email address',
                  prefixIcon: const Icon(LucideIcons.mail),
                  border: const OutlineInputBorder(),
                  hintStyle: GoogleFonts.lexend(fontSize: 14),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Filter by Roll Number',
                style: GoogleFonts.lexend(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: rollNoController,
                decoration: InputDecoration(
                  hintText: 'Enter roll number',
                  prefixIcon: const Icon(LucideIcons.hash),
                  border: const OutlineInputBorder(),
                  hintStyle: GoogleFonts.lexend(fontSize: 14),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        emailController.clear();
                        rollNoController.clear();
                        setState(() {
                          _currentEmailFilter = '';
                          _currentRollNoFilter = '';
                        });
                        Navigator.of(context).pop();
                        context.read<StudentBloc>().add(
                          InitializeStudentPaging(
                            extended: false,
                            classIds: widget.classroomId,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Tk.rule,
                        foregroundColor: Tk.ink,
                      ),
                      child: Text(
                        'Clear Filters',
                        style: GoogleFonts.lexend(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _currentEmailFilter = emailController.text.trim();
                          _currentRollNoFilter = rollNoController.text.trim();
                        });
                        Navigator.of(context).pop();
                        context.read<StudentBloc>().add(
                          SearchStudents(
                            email: _currentEmailFilter.isEmpty
                                ? null
                                : _currentEmailFilter,
                            rollNo: _currentRollNoFilter.isEmpty
                                ? null
                                : _currentRollNoFilter,
                            searchQuery: _currentSearchQuery.isEmpty
                                ? null
                                : _currentSearchQuery,
                            classIds: widget.classroomId,
                            extended: false,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Tk.cobalt,
                        foregroundColor: Colors.white,
                      ),
                      child: Text(
                        'Apply Filters',
                        style: GoogleFonts.lexend(),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ).then((_) {
      emailController.dispose();
      rollNoController.dispose();
    });
  }

  @override
  void initState() {
    super.initState();
    // Fetch classroom details first
    context.read<ClassroomBloc>().add(
      FetchClassroomById(id: widget.classroomId, extended: false),
    );
    // Initialize student paging with classIds filter
    context.read<StudentBloc>().add(
      InitializeStudentPaging(extended: false, classIds: widget.classroomId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (result, object) {
        context.read<ClassroomBloc>().add(
          InitializeClassroomPaging(extended: false),
        );
      },
      child: Scaffold(
        backgroundColor: Tk.paper,
        body: Container(
          margin: const EdgeInsets.symmetric(horizontal: 100, vertical: 50),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: BlocListener<ClassroomBloc, ClassroomState>(
                      listener: (context, state) {
                        if (state is ClassroomSingleOriginalSuccess) {
                          setState(() {
                            _classroom = state.classroom;
                          });
                        }
                      },
                      child: Column(
                        spacing: 16,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AutoSizeText(
                            _classroom != null
                                ? _classroom!.name
                                : "Loading Classroom...",
                            maxLines: 2,
                            minFontSize: 80,
                            style: GoogleFonts.bricolageGrotesque(fontSize: 80),
                          ),
                          AutoSizeText(
                            "Browse and manage students in this classroom",
                            maxLines: 1,
                            minFontSize: 24,
                            style: GoogleFonts.bricolageGrotesque(
                              fontSize: 24,
                              color: Tk.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),
              // Search bar with filters
              Row(
                children: [
                  Expanded(
                    child: SearchBar(
                      controller: _searchController,
                      leading: const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Icon(LucideIcons.search),
                      ),
                      backgroundColor: WidgetStateProperty.all(Colors.white),
                      hintText:
                          "Search students by name, email, or roll number",
                      hintStyle: WidgetStateProperty.all(
                        GoogleFonts.lexend(
                          fontSize: 16,
                          color: Tk.inkMuted,
                        ),
                      ),
                      onSubmitted: (value) => _performSearch(),
                      trailing: [
                        if (_currentSearchQuery.isNotEmpty)
                          IconButton(
                            icon: const Icon(LucideIcons.x),
                            onPressed: _clearSearch,
                            tooltip: 'Clear search',
                          ),
                        IconButton(
                          icon: const Icon(LucideIcons.search),
                          onPressed: _performSearch,
                          tooltip: 'Search',
                        ),
                        PopupMenuButton<String>(
                          icon: const Icon(LucideIcons.listFilter),
                          tooltip: 'Advanced filters',
                          onSelected: (value) {
                            _showAdvancedFiltersDialog();
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'filters',
                              child: Row(
                                children: [
                                  Icon(LucideIcons.slidersHorizontal),
                                  SizedBox(width: 8),
                                  Text('Advanced Filters'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Expanded(
                child: BlocBuilder<StudentBloc, StudentState>(
                  builder: (context, state) {
                    if (state is StudentOriginalSuccess) {
                      return PagedListView<int, Student>(
                        state: state.pagingState,
                        fetchNextPage: () {
                          context.read<StudentBloc>().add(
                            FetchNextStudentPage(
                              pageSize: _pageSize,
                              classIds: widget.classroomId,
                              email: _currentEmailFilter.isEmpty
                                  ? null
                                  : _currentEmailFilter,
                              rollNo: _currentRollNoFilter.isEmpty
                                  ? null
                                  : _currentRollNoFilter,
                              searchQuery: _currentSearchQuery.isEmpty
                                  ? null
                                  : _currentSearchQuery,
                            ),
                          );
                        },
                        builderDelegate: PagedChildBuilderDelegate<Student>(
                          itemBuilder: (context, item, index) => Container(
                            margin: const EdgeInsets.only(bottom: 16.0),
                            child: StudentTile(
                              student: item,
                              index: index,
                              classroomId: widget.classroomId,
                            ),
                          ),
                          noItemsFoundIndicatorBuilder: (context) =>
                              const Center(
                                child: Text(
                                  "No students found in this classroom.",
                                ),
                              ),
                          firstPageErrorIndicatorBuilder: (context) =>
                              const Center(
                                child: Text("Error loading students"),
                              ),
                        ),
                      );
                    }
                    if (state is StudentFailure) {
                      return Center(
                        child: Text('Error loading students: ${state.error}'),
                      );
                    }
                    if (state is StudentInitial) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
