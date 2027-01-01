import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../folio_help.dart';

/// Folio's answer to a practice-set request, with the chat where the set will land.
class FolioAnswer extends StatelessWidget {
  const FolioAnswer({super.key, required this.ask});

  final FolioAsk ask;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(color: tk.folioSoft, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (ask.reply.isNotEmpty)
            Text(
              ask.reply,
              style: TkType.sans(fontSize: 14, color: tk.folioInk).copyWith(height: 20 / 14),
            ),
          const SizedBox(height: 6),
          TkLink(label: context.t.reports.folio.openChat, icon: LucideIcons.arrowRight, fontSize: 13, onPressed: () => GoRouter.maybeOf(context)?.go('/folio?chat=${ask.chatId}')),
        ],
      ),
    );
  }
}
