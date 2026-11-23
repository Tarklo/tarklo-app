import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../models/question_bank.dart';
import 'package:tarklo/theme/tarklo_theme.dart';

class QuestionBankTile extends StatelessWidget {
  final QuestionBank bank;

  const QuestionBankTile({super.key, required this.bank});

  @override
  Widget build(BuildContext context) {
    final random = Random();
    final List<Color> colors = [
      Tk.danger,
      Tk.cobalt,
      Tk.mintInk,
      Tk.coralInk,
      Tk.cobalt,
      Tk.cobalt,
      Tk.cobalt,
      Tk.danger,
    ];

    // Generate a list of colors ensuring no adjacent chips have the same color
    List<Color> chipColors = [];
    for (int i = 0; i < bank.tags.length; i++) {
      Color color;
      do {
        color = colors[random.nextInt(colors.length)];
      } while (i > 0 && color == chipColors[i - 1]);
      chipColors.add(color);
    }

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: FilledButton.tonal(
        style: FilledButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Tk.ink,
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () => context.go('/teacher-dashboard/questions?bank=${bank.id}'),
        child: Container(
          alignment: Alignment.centerLeft,
          child: Column(
            spacing: 14,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                bank.name,
                style: GoogleFonts.bricolageGrotesque(
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Topic: ${bank.topic}',
                style: GoogleFonts.lexend(fontSize: 18, fontWeight: FontWeight.w400),
              ),
              Wrap(
                spacing: 8,
                children: List.generate(
                  bank.tags.length,
                  (index) => Chip(
                    label: Text(bank.tags[index], style: GoogleFonts.lexend(color: Colors.white)),
                    backgroundColor: chipColors[index],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                      side: BorderSide(
                        color: Colors.transparent,
                        width: 0,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
