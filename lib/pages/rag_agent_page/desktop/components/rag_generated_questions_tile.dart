import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../dto/rag/generated_questions_response.dart';
import 'generated_questions_choice_dialog.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class RagGeneratedQuestionsTile extends StatelessWidget {
  final GeneratedQuestionsResponse response;
  final String bankId;

  const RagGeneratedQuestionsTile({
    super.key,
    required this.response,
    required this.bankId,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Corpus Used: ${response.corpusUsed}', style: GoogleFonts.lexend(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text('Total Questions Generated: ${response.totalQuestionsGenerated}', style: GoogleFonts.lexend(fontSize: 14)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildCount('MCQ', response.mcqs.length),
                _buildCount('MSQ', response.msqs.length),
                _buildCount('NAT', response.nats.length),
                _buildCount('Subjective', response.subjectives.length),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton.tonal(
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                backgroundColor: Tk.cobaltSoft,
              ),
              onPressed: () async {
                await showDialog(
                  context: context,
                  builder: (ctx) => GeneratedQuestionsChoiceDialog(
                    response: response,
                    bankId: bankId,
                  ),
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Select & Save Questions', style: GoogleFonts.lexend(fontSize: 14)),
                  const SizedBox(width: 8),
                  Icon(LucideIcons.save, size: 16, color: Tk.cobaltStrong),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCount(String label, int count) {
    return Chip(
      elevation: 0,
      backgroundColor: Tk.rule,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.transparent, width: 0),
        borderRadius: BorderRadius.circular(8),
      ),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 4),
          Text(count.toString(), style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}

