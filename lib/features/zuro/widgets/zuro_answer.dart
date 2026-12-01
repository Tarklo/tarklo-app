import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../zuro_help.dart';

/// Zuro's answer to a practice-set request, with the chat where the set will land.
class ZuroAnswer extends StatelessWidget {
  const ZuroAnswer({super.key, required this.ask});

  final ZuroAsk ask;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (ask.reply.isNotEmpty)
            Text(
              ask.reply,
              style: TkType.sans(fontSize: 14, color: tk.marigoldInk).copyWith(height: 20 / 14),
            ),
          const SizedBox(height: 6),
          TkLink(label: context.t.reports.zuro.openChat, icon: LucideIcons.arrowRight, fontSize: 13, onPressed: () => GoRouter.maybeOf(context)?.go('/zuro?chat=${ask.chatId}')),
        ],
      ),
    );
  }
}
