import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/questions/variation_spec.dart';
import 'package:tarklo/theme/tarklo_theme.dart';

/// Languages a question can be translated into when generating a variant.
///
/// `null` means "no translation" — the variant stays in the original
/// language. Keep this list short; it grows as translation is actually
/// wired up on the backend.
const Map<String?, String> kVariationLanguages = {
  null: 'No translation',
  'hi': 'Hindi',
};

/// Lets a teacher switch on any mix of the variant dimensions described in
/// `PRODUCT.md`: values, wording, and language. (Format is deliberately left
/// out here — moving a question to a different format needs a backend that
/// can return a different question shape, which does not exist yet.)
class VariationOptionsPanel extends StatelessWidget {
  final VariationSpec spec;
  final ValueChanged<VariationSpec> onChanged;

  const VariationOptionsPanel({super.key, required this.spec, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Change', style: GoogleFonts.lexend(fontSize: 14, fontWeight: FontWeight.w500, color: Tk.inkMuted)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilterChip(
              label: const Text('Wording'),
              selected: spec.changeWording,
              onSelected: (value) => onChanged(spec.copyWith(changeWording: value)),
              selectedColor: Tk.mintSoft,
            ),
            FilterChip(
              label: const Text('Values'),
              selected: spec.changeValues,
              onSelected: (value) => onChanged(spec.copyWith(changeValues: value)),
              selectedColor: Tk.mintSoft,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text('Translate to', style: GoogleFonts.lexend(fontSize: 14, fontWeight: FontWeight.w500, color: Tk.inkMuted)),
        const SizedBox(height: 8),
        DropdownButton<String?>(
          value: spec.translateToLanguage,
          items: kVariationLanguages.entries
              .map((entry) => DropdownMenuItem<String?>(value: entry.key, child: Text(entry.value)))
              .toList(),
          onChanged: (value) => onChanged(spec.copyWith(translateToLanguage: () => value)),
        ),
      ],
    );
  }
}
