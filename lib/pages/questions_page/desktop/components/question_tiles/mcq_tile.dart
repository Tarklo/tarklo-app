import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../blocs/mcq_variation_generation/mcq_variation_bloc.dart';
import '../../../../../models/questions/mcq.dart';
import '../../../../../blocs/questions/questions_bloc.dart';
import '../../../../../services/question_api_service.dart';
import '../../../widgets/edit_mcq_dialog.dart';

import '../context_generation_dialog.dart';
import '../mcq_variation_dialog.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class MCQTile extends StatelessWidget {
  final MCQ mcq;
  final bool viewOnly;

  const MCQTile({super.key, required this.mcq, this.viewOnly = false});

  Future<void> _editQuestion(BuildContext context) async {
    final result = await showDialog<MCQ>(
      context: context,
      builder: (context) => EditMCQDialog(mcq: mcq),
    );

    if (result != null) {
      try {
        // Show loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 12),
                Text('Updating question...', style: GoogleFonts.lexend()),
              ],
            ),
            duration: const Duration(seconds: 2),
          ),
        );

        await QuestionApiService.updateMCQ(mcq, result);

        // Refresh questions list
        context.read<QuestionsBloc>().add(const LoadQuestions());

        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Question updated successfully!',
              style: GoogleFonts.lexend(),
            ),
            backgroundColor: Tk.mintInk,
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to update question: $e',
              style: GoogleFonts.lexend(),
            ),
            backgroundColor: Tk.danger,
          ),
        );
      }
    }
  }

  Future<void> _deleteQuestion(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Question', style: GoogleFonts.lexend()),
        content: Text(
          'Are you sure you want to delete this question? This action cannot be undone.',
          style: GoogleFonts.lexend(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('Cancel', style: GoogleFonts.lexend()),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: Tk.danger),
            child: Text(
              'Delete',
              style: GoogleFonts.lexend(color: Colors.white),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        // Show loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 12),
                Text('Deleting question...', style: GoogleFonts.lexend()),
              ],
            ),
            duration: const Duration(seconds: 2),
          ),
        );

        await QuestionApiService.deleteMCQ(mcq.id);

        // Refresh questions list
        context.read<QuestionsBloc>().add(const LoadQuestions());

        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Question deleted successfully!',
              style: GoogleFonts.lexend(),
            ),
            backgroundColor: Tk.mintInk,
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to delete question: $e',
              style: GoogleFonts.lexend(),
            ),
            backgroundColor: Tk.danger,
          ),
        );
      }
    }
  }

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
                  mcq.question,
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
                  'MCQ',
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
                  '${mcq.points} Points',
                  style: GoogleFonts.lexend(
                    fontSize: 18,
                    color: Tk.coralInk,
                  ),
                ),
              ),
            ],
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 12,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: mcq.options.length,
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.all(15),
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: (mcq.answerIndex == index && !viewOnly)
                      ? Tk.mintSoft
                      : Tk.paperSunk,
                ),
                child: Text(
                  mcq.options[index],
                  textAlign: TextAlign.start,
                  style: GoogleFonts.lexend(fontSize: 18, color: Tk.ink),
                ),
              );
            },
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
                              questionObject: mcq,
                              type: mcq.runtimeType.toString(),
                              id: mcq.id,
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
                          LucideIcons.network,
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
                          await showDialog(
                            context: context,
                            builder: (context) => PopScope(
                              onPopInvokedWithResult: (didPop, result) {
                                if (didPop) {
                                  context.read<MCQVariationBloc>().add(
                                    MCQVariationReset(),
                                  );
                                }
                              },
                              child: MCQVariationDialog(mcq: mcq),
                            ),
                          );
                        },
                        label: Text(
                          'Variations',
                          style: GoogleFonts.lexend(
                            fontSize: 16,
                            color: Tk.cobalt,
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
                        onPressed: () => _editQuestion(context),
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
                        onPressed: () => _deleteQuestion(context),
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
