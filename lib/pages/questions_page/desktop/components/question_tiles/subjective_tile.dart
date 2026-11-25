import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../blocs/questions/questions_bloc.dart';
import '../../../../../models/questions/subjective.dart';
import '../../../../../services/question_api_service.dart';
import '../../../widgets/edit_subjective_dialog.dart';

import '../context_generation_dialog.dart';
import '../question_segmentation_dialog.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SubjectiveTile extends StatelessWidget {
  final Subjective subjective;
  final bool viewOnly;

  const SubjectiveTile({
    super.key,
    required this.subjective,
    this.viewOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonal(
      onPressed: viewOnly ? null : () {},
      style: FilledButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Tk.rule,
        disabledBackgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Column(
        spacing: 20,
        children: [
          Row(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  subjective.question,
                  style: GoogleFonts.bricolageGrotesque(fontSize: 24, color: Tk.ink),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Tk.cobaltSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Text(
                  'Subjective',
                  style: GoogleFonts.lexend(
                    fontSize: 16,
                    color: Tk.cobaltStrong,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Tk.coralSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${subjective.points} Points',
                  style: GoogleFonts.lexend(
                    fontSize: 18,
                    color: Tk.coralInk,
                  ),
                ),
              ),
            ],
          ),
          if (!viewOnly)
            Row(
              children: [
                Spacer(),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                  ),
                  child: Row(
                    spacing: 20,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton.icon(
                        icon: Icon(
                          LucideIcons.lightbulb,
                          color: Tk.coralInk,
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 18,
                          ),
                          foregroundColor: Tk.coralInk,
                          backgroundColor: Tk.coralSoft,
                          overlayColor: Tk.coralSoft,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () async {
                          await showDialog(
                            context: context,
                            builder: (context) => ContextGenerationDialog(
                              questionObject: subjective,
                              type: subjective.runtimeType.toString(),
                              id: subjective.id,
                            ),
                          );
                        },
                        label: Text(
                          'Story Generation',
                          style: GoogleFonts.lexend(
                            fontSize: 16,
                            color: Tk.coralInk,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        icon: Icon(
                          LucideIcons.wandSparkles,
                          color: Tk.mintInk,
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 18,
                          ),
                          foregroundColor: Tk.mintInk,
                          backgroundColor: Tk.mintSoft,
                          overlayColor: Tk.mintSoft,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () async {
                          await showDialog(
                            context: context,
                            builder: (context) => QuestionSegmentationDialog(
                              questionObject: subjective,
                              type: "Subjective",
                              id: subjective.id,
                            ),
                          );
                        },
                        label: Text(
                          'Segment',
                          style: GoogleFonts.lexend(
                            fontSize: 16,
                            color: Tk.mintInk,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        icon: Icon(
                          LucideIcons.penLine,
                          color: Tk.cobalt,
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 18,
                          ),
                          foregroundColor: Tk.cobalt,
                          backgroundColor: Tk.cobaltSoft,
                          overlayColor: Tk.cobaltSoft,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () async {
                          final updatedSubjective =
                              await showDialog<Subjective>(
                                context: context,
                                builder: (context) => EditSubjectiveDialog(
                                  subjective: subjective,
                                ),
                              );

                          if (updatedSubjective != null) {
                            try {
                              await QuestionApiService.updateSubjective(
                                subjective,
                                updatedSubjective,
                              );
                              if (context.mounted) {
                                context.read<QuestionsBloc>().add(
                                  LoadQuestions(),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Subjective question updated successfully',
                                    ),
                                    backgroundColor: Tk.mintInk,
                                  ),
                                );
                              }
                            } catch (e) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Failed to update question: $e',
                                    ),
                                    backgroundColor: Tk.danger,
                                  ),
                                );
                              }
                            }
                          }
                        },
                        label: Text(
                          'Edit',
                          style: GoogleFonts.lexend(
                            fontSize: 16,
                            color: Tk.cobalt,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        icon: Icon(
                          LucideIcons.trash2,
                          color: Tk.danger,
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 18,
                          ),
                          foregroundColor: Tk.danger,
                          backgroundColor: Tk.dangerSoft,
                          overlayColor: Tk.dangerSoft,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () async {
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Delete Subjective Question'),
                              content: Text(
                                'Are you sure you want to delete this subjective question? This action cannot be undone.',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.of(context).pop(false),
                                  child: Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.of(context).pop(true),
                                  child: Text(
                                    'Delete',
                                    style: TextStyle(color: Tk.danger),
                                  ),
                                ),
                              ],
                            ),
                          );

                          if (confirmed == true) {
                            try {
                              await QuestionApiService.deleteSubjective(
                                subjective.id,
                              );
                              if (context.mounted) {
                                context.read<QuestionsBloc>().add(
                                  LoadQuestions(),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Subjective question deleted successfully',
                                    ),
                                    backgroundColor: Tk.mintInk,
                                  ),
                                );
                              }
                            } catch (e) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Failed to delete question: $e',
                                    ),
                                    backgroundColor: Tk.danger,
                                  ),
                                );
                              }
                            }
                          }
                        },
                        label: Text(
                          'Delete',
                          style: GoogleFonts.lexend(
                            fontSize: 16,
                            color: Tk.danger,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
