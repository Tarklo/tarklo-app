import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../models/questions/mcq.dart';
import '../../../models/questions/msq.dart';
import '../../../models/questions/nat.dart';
import '../../../models/questions/subjective.dart';
import '../../../repositories/mcq_repository.dart';
import '../../../repositories/msq_repository.dart';
import '../../../repositories/nat_repository.dart';
import '../../../repositories/subjective_repository.dart';
import 'components/context_genenration_dialog.dart';
import 'components/mcq_variation_dialog.dart';
import 'components/msq_variation_dialog.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class QuestionsMobile extends StatefulWidget {
  const QuestionsMobile({super.key});

  @override
  State<QuestionsMobile> createState() => _QuestionsMobileState();
}

class _QuestionsMobileState extends State<QuestionsMobile> {
  final MCQRepository _mcqRepository = MCQRepository();
  final MSQRepository _msqRepository = MSQRepository();
  final NATRepository _natRepository = NATRepository();
  final SubjectiveRepository _subjectiveRepository = SubjectiveRepository();

  List<dynamic> allQuestions = [];
  List<dynamic> filteredQuestions = [];
  String searchQuery = "";
  String searchMode = "Search by question";
  String selectedType = "All";
  double minPoints = 0;
  double maxPoints = 100;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        _mcqRepository.getMCQs(limit: 500),
        _msqRepository.getMSQs(limit: 500),
        _natRepository.getNATs(limit: 500),
        _subjectiveRepository.getSubjectives(limit: 500),
      ]);
      if (!mounted) return;
      setState(() {
        allQuestions = [...results[0], ...results[1], ...results[2], ...results[3]];
        _loading = false;
      });
      _applyFilters();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = error.toString();
      });
    }
  }

  void _filterQuestions(String query) {
    setState(() {
      searchQuery = query.toLowerCase();
      _applyFilters();
    });
  }

  void _applyFilters() {
    setState(() {
      filteredQuestions = allQuestions.where((question) {
        bool matchesSearch =
        searchMode == "Search by question" ? question.question.toLowerCase().contains(searchQuery) : true;
        bool matchesPoints =
        searchMode == "Filter by points" ? (question.points >= minPoints && question.points <= maxPoints) : true;
        bool matchesType = selectedType == "All" || _getQuestionTypeName(question) == selectedType;
        return matchesSearch && matchesPoints && matchesType;
      }).toList();
    });
  }

  String _getQuestionTypeName(dynamic question) {
    if (question is MCQ) return "MCQ";
    if (question is MSQ) return "MSQ";
    if (question is NAT) return "NAT";
    if (question is Subjective) return "Subjective";
    return question.runtimeType.toString();
  }

  void _updateSearchMode(String mode) {
    setState(() {
      searchMode = mode;
      searchQuery = "";
      filteredQuestions = allQuestions;

      if (mode == "Filter by points") {
        minPoints = 0;
        maxPoints = 100;
        _applyFilters();
      }
    });
  }

  void _updateQuestionType(String type) {
    setState(() {
      selectedType = type;
      _applyFilters();
    });
  }

  void _refreshQuestions() {
    _loadQuestions();
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Tk.mintInk),
              child: Text('Questions', style: TextStyle(fontSize: 24, color: Colors.white)),
            ),
            ListTile(
              leading: Icon(LucideIcons.house),
              title: Text('Dashboard'),
              onTap: () => context.go('/teacher-dashboard'),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: Text('Questions', style: GoogleFonts.lexend()),
        leading: IconButton(
          icon: const Icon(LucideIcons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () => context.go('/add-question'),
      //   child: const Icon(LucideIcons.plus),
      // ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Could not load questions from the server.',
                          style: GoogleFonts.lexend(fontSize: 16, fontWeight: FontWeight.w600),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(_error!, style: GoogleFonts.lexend(fontSize: 13), textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        ElevatedButton(onPressed: _loadQuestions, child: const Text('Retry')),
                      ],
                    ),
                  ),
                )
              : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Search and Filters
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: _filterQuestions,
                  decoration: InputDecoration(
                    hintText: 'Search questions_page...',
                    prefixIcon: Icon(LucideIcons.search, color: Tk.mintInk),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              PopupMenuButton<String>(
                onSelected: _updateSearchMode,
                icon: Icon(LucideIcons.listFilter, color: Tk.mintInk),
                itemBuilder: (_) => [
                  const PopupMenuItem(value: "Search by question", child: Text("Search by question")),
                  const PopupMenuItem(value: "Filter by points", child: Text("Filter by points")),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          DropdownButton<String>(
            value: selectedType,
            isExpanded: true,
            onChanged: (value) => _updateQuestionType(value!),
            items: ["All", "MCQ", "MSQ", "NAT", "Subjective"]
                .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                .toList(),
          ),
          // Points range filter (only show when "Filter by points" is selected)
          if (searchMode == "Filter by points") ...[
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Points Range:', style: GoogleFonts.lexend(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Min Points',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onChanged: (value) {
                              setState(() {
                                minPoints = double.tryParse(value) ?? 0;
                                _applyFilters();
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Max Points',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onChanged: (value) {
                              setState(() {
                                maxPoints = double.tryParse(value) ?? 100;
                                _applyFilters();
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 20),
          ...filteredQuestions.map((question) {
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      question.question,
                      style: GoogleFonts.lexend(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text("Type: ${question.runtimeType}", style: GoogleFonts.lexend(fontSize: 14)),
                    Text("Points: ${question.points}", style: GoogleFonts.lexend(fontSize: 14)),
                    if (question is MCQ || question is MSQ) ...[
                      const SizedBox(height: 6),
                      Text("Options:", style: GoogleFonts.lexend(fontSize: 14, fontWeight: FontWeight.w500)),
                      ...question.options.asMap().entries.map((entry) => Text(
                          "${String.fromCharCode(97 + entry.key as int)}) ${entry.value}",
                          style: GoogleFonts.lexend(fontSize: 14))),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(LucideIcons.lightbulb),
                            label: const Text('Context'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Tk.coralSoft,
                              foregroundColor: Tk.coralInk,
                            ),
                            onPressed: () async {
                              await showDialog(
                                context: context,
                                builder: (_) => ContextGenerationDialogMobile(
                                  questionObject: question,
                                  type: question.runtimeType.toString(),
                                  id: question.id,
                                ),
                              );
                              _refreshQuestions();
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        if (question is MCQ)
                          Expanded(
                            child: ElevatedButton.icon(
                              icon: const Icon(LucideIcons.network),
                              label: const Text('Variations'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Tk.cobaltSoft,
                                foregroundColor: Tk.cobaltStrong,
                              ),
                              onPressed: () async {
                                await showDialog(
                                  context: context,
                                  builder: (_) => MCQVariationDialogMobile(mcq: question),
                                );
                                _refreshQuestions();
                              },
                            ),
                          ),
                        if (question is MSQ)
                          Expanded(
                            child: ElevatedButton.icon(
                              icon: const Icon(LucideIcons.network),
                              label: const Text('Variations'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Tk.cobaltSoft,
                                foregroundColor: Tk.cobaltStrong,
                              ),
                              onPressed: () async {
                                await showDialog(
                                  context: context,
                                  builder: (_) => MSQVariationDialogMobile(msq: question),
                                );
                                _refreshQuestions();
                              },
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
