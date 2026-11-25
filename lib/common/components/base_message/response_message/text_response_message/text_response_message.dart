import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_context_menu/flutter_context_menu.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../../../dto/agents/agent_response.dart';
import '../../../../widgets/context_menu_item.dart';
import '../response_message.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

final class TextResponseMessage extends StatelessWidget implements ResponseMessage {
  final AIRawResponse response;

  const TextResponseMessage({super.key, required this.response});

  String _formatTime(DateTime? utcTime) {
    if (utcTime == null) return '';
    final localTime = utcTime.toLocal();
    return DateFormat('hh:mm a').format(localTime);
  }

  @override
  Widget build(BuildContext context) {
    return ContextMenuRegion(
      contextMenu: ContextMenu(
        entries: [
          CustomContextMenuItem(
            label: 'Copy',
            icon: LucideIcons.copy,
            onSelected: (_) {
              Clipboard.setData(ClipboardData(text: response.message));
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Message copied to clipboard')));
            },
          ),
          CustomContextMenuItem(
            label: 'Response Info',
            icon: LucideIcons.info,
            onSelected: (_) {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Response Info'),
                  content: Text(
                    'Agent: ${response.agentName}\nResponse Time: ${response.responseTime.toStringAsFixed(2)} seconds',
                  ),
                  actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close'))],
                ),
              );
            },
          ),
        ],
        padding: const EdgeInsets.symmetric(vertical: 8),
        boxDecoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Tk.rule),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Tk.mintSoft, borderRadius: BorderRadius.circular(12)),
        child: Column(
          spacing: 4,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Zuro",
              style: GoogleFonts.lexend(fontWeight: FontWeight.w700, color: Tk.inkMuted),
            ),
            Text(response.message, style: GoogleFonts.lexend(fontSize: 14, color: Tk.ink)),

            Text(_formatTime(response.createdAt), style: TextStyle(fontSize: 10, color: Tk.inkMuted)),
          ],
        ),
      ),
    );
  }
}
