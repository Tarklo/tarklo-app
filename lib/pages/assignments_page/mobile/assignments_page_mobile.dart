import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tarklo/lib.dart';
import '../../../blocs/assignment/assignment_bloc.dart';
import 'widgets/assignment_tile_mobile.dart';
import '../../../models/assignments.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AssignmentsPageMobile extends StatefulWidget {
  const AssignmentsPageMobile({super.key});

  @override
  State<AssignmentsPageMobile> createState() => _AssignmentsPageMobileState();
}

class _AssignmentsPageMobileState extends State<AssignmentsPageMobile> {
  final String _teacherId = '0692d515-1621-44ea-85e7-a41335858ee2';
  final TextEditingController _searchController = TextEditingController();
  String _currentSearchQuery = '';

  @override
  void initState() {
    context.read<AssignmentBloc>().add(InitializeAssignmentPaging(extended: false, teacherId: _teacherId));
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.isEmpty) {
      // Reset to original list without search
      context.read<AssignmentBloc>().add(InitializeAssignmentPaging(extended: false, teacherId: _teacherId));
    } else {
      // Perform search
      context.read<AssignmentBloc>().add(
        SearchAssignments(
          teacherId: _teacherId,
          searchQuery: query,
          extended: false,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tk.paperSunk,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          "Assignments",
          style: GoogleFonts.bricolageGrotesque(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Tk.ink,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Add filter functionality
            },
            icon: Icon(LucideIcons.listFilter, color: Tk.inkMuted),
          ),
          IconButton(
            onPressed: () {
              // TODO: Add sort functionality
            },
            icon: Icon(LucideIcons.arrowUpDown, color: Tk.inkMuted),
          ),
        ],
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     // TODO: Add create assignment functionality
      //   },
      //   backgroundColor: Tk.coralInk,
      //   foregroundColor: Colors.white,
      //   child: const Icon(LucideIcons.plus),
      // ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<AssignmentBloc>().add(InitializeAssignmentPaging(extended: false, teacherId: _teacherId));
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Search Bar
              _buildSearchBar(),
              const SizedBox(height: 16),
              
              // Quick Stats
              _buildQuickStats(),
              const SizedBox(height: 16),
              
              // Assignments List
              Expanded(
                child: _buildAssignmentsList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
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
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: "Search assignments...",
          hintStyle: GoogleFonts.lexend(
            fontSize: 16,
            color: Tk.inkMuted,
          ),
          prefixIcon: Icon(LucideIcons.search, color: Tk.inkMuted),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _currentSearchQuery = '';
                    });
                    _performSearch('');
                  },
                  icon: Icon(LucideIcons.x, color: Tk.inkMuted),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        onChanged: (value) {
          setState(() {
            _currentSearchQuery = value;
          });
          _performSearch(value);
        },
      ),
    );
  }

  Widget _buildQuickStats() {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem(
              icon: LucideIcons.fileText,
              label: 'Total',
              value: '24',
              color: Tk.cobalt,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildStatItem(
              icon: LucideIcons.clock,
              label: 'Due Soon',
              value: '3',
              color: Tk.coralInk,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildStatItem(
              icon: LucideIcons.circleCheck,
              label: 'Completed',
              value: '18',
              color: Tk.mintInk,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: GoogleFonts.lexend(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Tk.ink,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: GoogleFonts.lexend(
            fontSize: 12,
            color: Tk.inkMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildAssignmentsList() {
    return BlocBuilder<AssignmentBloc, AssignmentState>(
      builder: (context, state) {
        if (state is AssignmentOriginalSuccess) {
          return PagedListView<int, Assignment>(
            state: state.pagingState,
            fetchNextPage: () {
              context.read<AssignmentBloc>().add(
                FetchNextAssignmentPage(
                  teacherId: _teacherId, 
                  extended: false,
                  searchQuery: _currentSearchQuery.isNotEmpty ? _currentSearchQuery : null,
                ),
              );
            },
            builderDelegate: PagedChildBuilderDelegate<Assignment>(
              itemBuilder: (context, item, index) => AssignmentTileMobile(assignment: item),
              noItemsFoundIndicatorBuilder: (context) => _buildEmptyState(),
              firstPageErrorIndicatorBuilder: (context) => _buildErrorState(),
              newPageErrorIndicatorBuilder: (context) => _buildErrorState(),
              firstPageProgressIndicatorBuilder: (context) => _buildLoadingState(),
              newPageProgressIndicatorBuilder: (context) => _buildPaginationLoading(),
            ),
          );
        } else if (state is AssignmentFailure) {
          return _buildErrorState();
        } else {
          return _buildLoadingState();
        }
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            LucideIcons.fileText,
            size: 80,
            color: Tk.ruleStrong,
          ),
          const SizedBox(height: 16),
          Text(
            'No assignments found',
            style: GoogleFonts.lexend(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Tk.inkMuted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first assignment to get started',
            style: GoogleFonts.lexend(
              fontSize: 14,
              color: Tk.inkMuted,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              // TODO: Navigate to create assignment
            },
            icon: const Icon(LucideIcons.plus),
            label: Text(
              'Create Assignment',
              style: GoogleFonts.lexend(fontWeight: FontWeight.w600),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Tk.coralInk,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            LucideIcons.circleAlert,
            size: 80,
            color: Tk.danger,
          ),
          const SizedBox(height: 16),
          Text(
            'Something went wrong',
            style: GoogleFonts.lexend(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Tk.danger,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Unable to load assignments. Please try again.',
            style: GoogleFonts.lexend(
              fontSize: 14,
              color: Tk.inkMuted,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              context.read<AssignmentBloc>().add(InitializeAssignmentPaging(extended: false, teacherId: _teacherId));
            },
            icon: const Icon(LucideIcons.refreshCw),
            label: Text(
              'Try Again',
              style: GoogleFonts.lexend(fontWeight: FontWeight.w600),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Tk.coralInk,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Tk.coralInk),
          ),
          const SizedBox(height: 16),
          Text(
            'Loading assignments...',
            style: GoogleFonts.lexend(
              fontSize: 16,
              color: Tk.inkMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaginationLoading() {
    return Container(
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Tk.coralInk),
      ),
    );
  }
}
