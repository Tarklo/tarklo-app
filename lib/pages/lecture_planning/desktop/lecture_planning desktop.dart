import 'package:auto_size_text/auto_size_text.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lumen_slate/lib.dart';

import '../../../blocs/lecture_planning/lecture_planning_bloc.dart';

class LecturePlanningDesktop extends StatefulWidget {
  const LecturePlanningDesktop({super.key});

  @override
  State<LecturePlanningDesktop> createState() => _LecturePlanningDesktopState();
}

class _LecturePlanningDesktopState extends State<LecturePlanningDesktop> with TickerProviderStateMixin {
  final _topicController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _durationController = TextEditingController();

  String? _selectedDuration;
  String? _selectedDifficulty;

  bool _showStage2 = false;
  bool _showStage3 = false;

  late final AnimationController _stage2Controller;
  late final AnimationController _stage3Controller;

  bool _didLoadBlocState = false;

  @override
  void initState() {
    super.initState();
    _stage2Controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _stage3Controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didLoadBlocState) return;

    // Read current bloc state (use whatever state the bloc is in right now)
    final bloc = context.read<LecturePlanningBloc>();
    final state = bloc.state;

    if (state is LecturePlanningStageThreeSaved) {
      _topicController.text = state.topic;
      _descriptionController.text = state.description;
      _selectedDuration = state.duration;
      _selectedDifficulty = state.difficulty;
      _showStage2 = true;
      _showStage3 = true;
      _stage2Controller.value = 1.0;
      _stage3Controller.value = 1.0;
    } else if (state is LecturePlanningStageTwoSaved) {
      _topicController.text = state.topic;
      _descriptionController.text = state.description;
      _selectedDuration = state.duration;
      _showStage2 = true;
      _stage2Controller.value = 1.0;
    } else if (state is LecturePlanningStageOneSaved) {
      _topicController.text = state.topic;
      _descriptionController.text = state.description;
      _showStage2 = true;
      _stage2Controller.value = 1.0;
    }

    _didLoadBlocState = true;
  }

  @override
  void dispose() {
    _topicController.dispose();
    _descriptionController.dispose();
    _durationController.dispose();
    _stage2Controller.dispose();
    _stage3Controller.dispose();
    super.dispose();
  }

  void _submitStage1() {
    // Validate topic (simple)
    if (_topicController.text.trim().isEmpty) return;

    // Dispatch to bloc with whatever state it's in
    context.read<LecturePlanningBloc>().add(
      StageOneSubmitted(topic: _topicController.text.trim(), description: _descriptionController.text.trim()),
    );

    setState(() {
      _showStage2 = true;
    });
    _stage2Controller.forward();

    // NOTE: repository/API TODOs remain in the bloc implementation
  }

  void _submitStage2() {
    final rawDuration = (_selectedDuration == 'Custom') ? _durationController.text.trim() : (_selectedDuration ?? '');
    if (rawDuration.isEmpty) return;

    final durationValue = (_selectedDuration == 'Custom') ? '$rawDuration mins' : _selectedDuration!;

    // Dispatch stage two
    context.read<LecturePlanningBloc>().add(StageTwoSubmitted(duration: durationValue));

    setState(() {
      _showStage3 = true;
    });
    _stage3Controller.forward();

    // NOTE: repository/API TODOs remain in the bloc implementation
  }

  void _submitStage3() {
    if ((_selectedDifficulty ?? '').isEmpty) return;

    // Dispatch stage three to update bloc state
    context.read<LecturePlanningBloc>().add(StageThreeSubmitted(difficulty: _selectedDifficulty!));

    // Final submission - collect all values
    final plan = {
      'topic': _topicController.text.trim(),
      'description': _descriptionController.text.trim(),
      'duration': _selectedDuration == 'Custom' ? '${_durationController.text.trim()} mins' : _selectedDuration,
      'difficulty': _selectedDifficulty,
    };

    // Dispatch final submit event (the bloc has TODO for repository integration)
    context.read<LecturePlanningBloc>().add(SubmitLecturePlan(plan: plan));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LecturePlanningBloc, LecturePlanningState>(
      listener: (context, state) {
        if (state is LecturePlanningSubmitting) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Submitting lecture plan...')));
        } else if (state is LecturePlanningSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Lecture plan saved: ${state.plan['topic']}')));
        } else if (state is LecturePlanningFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
        }
      },
      child: ResponsiveScaledBox(
        width: AppConstants.desktopScaleWidth,
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 100, vertical: 50),
              child: Column(
                spacing: 20,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: AutoSizeText(
                      "Lecture Planning",
                      maxLines: 2,
                      minFontSize: 80,
                      style: GoogleFonts.poppins(fontSize: 80),
                    ),
                  ),
                  const SizedBox(height: 50),
                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          color: Colors.white,
                          elevation: 6,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 55.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Create a new lecture plan',
                                  style: GoogleFonts.jost(fontSize: 36, fontWeight: FontWeight.w500),
                                ),
                                const SizedBox(height: 18),

                                // Stage 1 - Topic & Description
                                Text(
                                  'Stage 1: Topic & description',
                                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w500),
                                ),
                                const SizedBox(height: 16),
                                TextField(
                                  controller: _topicController,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                    labelText: 'Topic',
                                    hintText: 'e.g. Introduction to Newtonian Mechanics',
                                  ),
                                  onSubmitted: (_) => _submitStage1(),
                                ),
                                const SizedBox(height: 21),
                                TextField(
                                  controller: _descriptionController,
                                  maxLines: 4,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                    labelText: 'Short description',
                                    hintText: 'A short summary of what this lecture will cover',
                                  ),
                                  onSubmitted: (_) => _submitStage1(),
                                ),
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.teal.shade300,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                      ),
                                      onPressed: _submitStage1,
                                      child: Text('Continue', style: GoogleFonts.poppins()),
                                    ),
                                    const SizedBox(width: 12),
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.redAccent.shade200,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                      ),
                                      onPressed: () {
                                        _showStage2 = false;
                                        _showStage3 = false;
                                        _selectedDuration = null;
                                        _selectedDifficulty = null;
                                        _durationController.clear();
                                        _stage3Controller.reverse();
                                        _stage2Controller.reverse();
                                        _topicController.clear();
                                        _descriptionController.clear();
                                      },
                                      child: Text('Clear', style: GoogleFonts.poppins()),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 18),

                                // Stage 2 - Duration (fade in)
                                SizeTransition(
                                  sizeFactor: CurvedAnimation(parent: _stage2Controller, curve: Curves.easeInOut),
                                  axisAlignment: -1.0,
                                  child: FadeTransition(
                                    opacity: _stage2Controller,
                                    child: Opacity(
                                      // keep interaction blocked when not shown
                                      opacity: _showStage2 ? 1.0 : 0.0,
                                      child: IgnorePointer(
                                        ignoring: !_showStage2,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Stage 2: Duration',
                                              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w500),
                                            ),
                                            const SizedBox(height: 8),
                                            Wrap(
                                              spacing: 12,
                                              runSpacing: 8,
                                              children: [
                                                _durationOption('15 mins'),
                                                _durationOption('30 mins'),
                                                _durationOption('45 mins'),
                                                _durationOption('60 mins'),
                                                _durationOption('Custom'),
                                              ],
                                            ),
                                            if (_selectedDuration == 'Custom') ...[
                                              const SizedBox(height: 12),
                                              SizedBox(
                                                width: 220,
                                                child: TextField(
                                                  controller: _durationController,
                                                  keyboardType: TextInputType.number,
                                                  decoration: InputDecoration(
                                                    border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.all(Radius.circular(10)),
                                                    ),
                                                    labelText: 'Custom duration (minutes)',
                                                  ),
                                                ),
                                              ),
                                            ],
                                            const SizedBox(height: 24),
                                            Row(
                                              children: [
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: Colors.teal.shade300,
                                                    foregroundColor: Colors.white,
                                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                                  ),
                                                  onPressed: (_selectedDuration == null) ? null : _submitStage2,
                                                  child: Text('Continue', style: GoogleFonts.poppins()),
                                                ),
                                                const SizedBox(width: 12),
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: Colors.redAccent.shade200,
                                                    foregroundColor: Colors.white,
                                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                                  ),
                                                  onPressed: () {
                                                    setState(() {
                                                      _showStage2 = false;
                                                      _showStage3 = false;
                                                      _selectedDuration = null;
                                                      _durationController.clear();
                                                      _stage3Controller.reverse();
                                                      _stage2Controller.reverse();
                                                    });
                                                  },
                                                  child: Text('Back', style: GoogleFonts.poppins()),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 18),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                // Stage 3 - Target difficulty (fade in)
                                SizeTransition(
                                  sizeFactor: CurvedAnimation(parent: _stage3Controller, curve: Curves.easeInOut),
                                  axisAlignment: -1.0,
                                  child: FadeTransition(
                                    opacity: _stage3Controller,
                                    child: Opacity(
                                      opacity: _showStage3 ? 1.0 : 0.0,
                                      child: IgnorePointer(
                                        ignoring: !_showStage3,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Stage 3: Target difficulty',
                                              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w500),
                                            ),
                                            const SizedBox(height: 8),
                                            Wrap(
                                              spacing: 12,
                                              children: [
                                                _difficultyChip('Easy'),
                                                _difficultyChip('Medium'),
                                                _difficultyChip('Hard'),
                                              ],
                                            ),
                                            const SizedBox(height: 24),
                                            Row(
                                              children: [
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: Colors.teal.shade300,
                                                    foregroundColor: Colors.white,
                                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                                  ),
                                                  onPressed: (_selectedDifficulty == null) ? null : _submitStage3,
                                                  child: Text('Finish', style: GoogleFonts.poppins()),
                                                ),
                                                const SizedBox(width: 12),
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: Colors.redAccent.shade200,
                                                    foregroundColor: Colors.white,
                                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                                  ),
                                                  onPressed: () {
                                                    setState(() {
                                                      _showStage3 = false;
                                                      _selectedDifficulty = null;
                                                      _stage3Controller.reverse();
                                                    });
                                                  },
                                                  child: Text('Back', style: GoogleFonts.poppins()),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(child: Container(color: Colors.red,))
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _durationOption(String label) {
    final selected = _selectedDuration == label;
    return ChoiceChip(
      label: Text(label, style: GoogleFonts.poppins()),
      selected: selected,
      onSelected: (v) {
        setState(() {
          _selectedDuration = v ? label : null;
          if (_selectedDuration != 'Custom') {
            _durationController.clear();
          }
        });
      },
    );
  }

  Widget _difficultyChip(String label) {
    final selected = _selectedDifficulty == label;
    return ChoiceChip(
      label: Text(label, style: GoogleFonts.poppins()),
      selected: selected,
      onSelected: (v) {
        setState(() {
          _selectedDifficulty = v ? label : null;
        });
      },
    );
  }
}
