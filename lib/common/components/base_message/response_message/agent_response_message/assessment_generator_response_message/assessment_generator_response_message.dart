import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../dto/agents/assessor_agent_response.dart';
import '../agent_response_message.dart';

final class AssessmentGeneratorResponseMessage extends StatelessWidget implements AgentResponseMessage {
  final AssessorAgentResponse response;

  const AssessmentGeneratorResponseMessage({super.key, required this.response});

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
            Text('Assessment Summary', style: GoogleFonts.lexend(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 8),
            Text(
              'Total Points: ${response.totalPointsAwarded} / ${response.totalMaxPoints}',
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            Text(
              'Percentage Score: ${response.percentageScore.toStringAsFixed(2)}%',
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            const SizedBox(height: 12),
            if (response.mcqResults != null && response.mcqResults!.isNotEmpty)
              _buildSection(
                'MCQ Results',
                response.mcqResults!.asMap().entries.map((entry) {
                  final i = entry.key;
                  final e = entry.value;
                  return 'Q: ${i + 1} | Your Ans: ${e.studentAnswer} | Correct: ${e.correctAnswer} | Points: ${e.pointsAwarded}/${e.maxPoints} | ${e.isCorrect ? "Correct" : "Wrong"}';
                }).toList(),
              ),
            if (response.msqResults != null && response.msqResults!.isNotEmpty)
              _buildSection(
                'MSQ Results',
                response.msqResults!.asMap().entries.map((entry) {
                  final i = entry.key;
                  final e = entry.value;
                  return 'Q: ${i + 1} | Your Ans: ${e.studentAnswers.join(",")} | Correct: ${e.correctAnswers.join(",")} | Points: ${e.pointsAwarded}/${e.maxPoints} | ${e.isCorrect ? "Correct" : "Wrong"}';
                }).toList(),
              ),
            if (response.natResults != null && response.natResults!.isNotEmpty)
              _buildSection(
                'NAT Results',
                response.natResults!.asMap().entries.map((entry) {
                  final i = entry.key;
                  final e = entry.value;
                  return 'Q: ${i + 1} | Your Ans: ${e.studentAnswer} | Correct: ${e.correctAnswer} | Points: ${e.pointsAwarded}/${e.maxPoints} | ${e.isCorrect ? "Correct" : "Wrong"}';
                }).toList(),
              ),
            if (response.subjectiveResults != null && response.subjectiveResults!.isNotEmpty)
              _buildSection(
                'Subjective Results',
                response.subjectiveResults!.asMap().entries.map((entry) {
                  final i = entry.key;
                  final e = entry.value;
                  return 'Q: ${i + 1} | Points: ${e.pointsAwarded}/${e.maxPoints}\nFeedback: ${e.assessmentFeedback}';
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<String> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.lexend(fontWeight: FontWeight.w600, fontSize: 16)),
          const SizedBox(height: 4),
          ...items.map(
            (e) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 2.0),
              child: Text(e, style: GoogleFonts.lexend(fontSize: 13)),
            ),
          ),
        ],
      ),
    );
  }
}
