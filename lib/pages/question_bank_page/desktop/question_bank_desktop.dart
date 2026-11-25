import 'package:auto_size_text/auto_size_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../blocs/question_bank/question_bank_bloc.dart';

import '../../../constants/app_constants.dart';
import '../../../models/question_bank.dart';
import 'components/question_bank_tile.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class QuestionBankPageDesktop extends StatefulWidget {
  const QuestionBankPageDesktop({super.key});

  @override
  QuestionBankPageDesktopState createState() => QuestionBankPageDesktopState();
}

class QuestionBankPageDesktopState extends State<QuestionBankPageDesktop> {
  final String _teacherId = '0692d515-1621-44ea-85e7-a41335858ee2';
  String _currentSearchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<QuestionBankBloc>().add(InitializeQuestionBankPaging(teacherId: _teacherId));
  }

  void _performSearch(String query) {
    setState(() {
      _currentSearchQuery = query;
    });

    if (query.isEmpty) {
      // Reset to original list without search
      context.read<QuestionBankBloc>().add(InitializeQuestionBankPaging(teacherId: _teacherId));
    } else {
      // Perform search
      print('Performing search with query: "$query"'); // Debug print
      context.read<QuestionBankBloc>().add(
        SearchQuestionBanks(
          teacherId: _teacherId,
          searchQuery: query,
        ),
      );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaledBox(
      width: AppConstants.desktopScaleWidth,
      child: Scaffold(
        backgroundColor: Tk.paper,
        // floatingActionButton: FloatingActionButton(
        //   onPressed: () => context.go('/add_question_bank'),
        //   child: Icon(LucideIcons.plus),
        // ),
        body: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 100, vertical: 50),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: AutoSizeText(
                    "Question Banks",
                    maxLines: 2,
                    minFontSize: 80,
                    style: GoogleFonts.bricolageGrotesque(fontSize: 80),
                  ),
                ),
                const SizedBox(height: 50),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Question Banks List Container
                    Expanded(
                      flex: 5,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: Tk.paperSunk, borderRadius: BorderRadius.circular(30)),
                        child: Column(
                          children: [
                            // Search Bar
                            Row(
                              children: [
                                Expanded(
                                  child: SearchBar(
                                    controller: _searchController,
                                    onChanged: (value) {
                                      _performSearch(value);
                                    },
                                    leading: const Padding(
                                      padding: EdgeInsets.only(left: 12.0),
                                      child: Icon(LucideIcons.search),
                                    ),
                                    backgroundColor: WidgetStateProperty.all(Colors.white),
                                    hintText: "Search question banks",
                                    hintStyle: WidgetStateProperty.all(
                                      GoogleFonts.lexend(fontSize: 16, color: Tk.ink),
                                    ),
                                    trailing: _currentSearchQuery.isNotEmpty ? [
                                      IconButton(
                                        icon: const Icon(LucideIcons.x),
                                        onPressed: () {
                                          setState(() {
                                            _currentSearchQuery = '';
                                          });
                                          _searchController.clear();
                                          _performSearch('');
                                        },
                                      ),
                                    ] : null,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            // Paginated Question Banks List
                            SizedBox(
                              height: 580,
                              child: BlocBuilder<QuestionBankBloc, PagingState<int, QuestionBank>>(
                                builder: (context, state) => PagedListView<int, QuestionBank>(
                                  state: state,
                                  fetchNextPage: () {
                                    context.read<QuestionBankBloc>().add(
                                      FetchNextQuestionBankPage(
                                        teacherId: _teacherId,
                                        searchQuery: _currentSearchQuery.isNotEmpty ? _currentSearchQuery : null,
                                      ),
                                    );
                                  },
                                  builderDelegate: PagedChildBuilderDelegate(
                                    itemBuilder: (context, item, index) => QuestionBankTile(bank: item),
                                    noItemsFoundIndicatorBuilder: (context) =>
                                        Center(child: Text('No question banks found')),
                                    firstPageErrorIndicatorBuilder: (context) => Center(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(LucideIcons.circleAlert, size: 64, color: Tk.danger),
                                          const SizedBox(height: 16),
                                          Text(
                                            'Error loading question banks',
                                            style: GoogleFonts.lexend(fontSize: 18, color: Tk.danger),
                                          ),
                                          const SizedBox(height: 12),
                                          ElevatedButton(
                                            onPressed: () {
                                              context.read<QuestionBankBloc>().add(
                                                InitializeQuestionBankPaging(teacherId: _teacherId),
                                              );
                                            },
                                            child: const Text('Retry'),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Gap between columns
                    const SizedBox(width: 50),
                    // Right Container for Info Panel
                    Expanded(
                      flex: 2,
                      child: Container(
                        height: 700,
                        padding: const EdgeInsets.all(40),
                        decoration: BoxDecoration(color: Tk.paperSunk, borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text('Info Card', style: GoogleFonts.bricolageGrotesque(fontSize: 42, fontWeight: FontWeight.w400)),
                            // You may want to update this to show total from API
                            SizedBox(height: 20),
                            Text('Total Banks: 6', style: GoogleFonts.bricolageGrotesque(fontSize: 24, fontWeight: FontWeight.w400)),
                          ],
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
    );
  }
}
