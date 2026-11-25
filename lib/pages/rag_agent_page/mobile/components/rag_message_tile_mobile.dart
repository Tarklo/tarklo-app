import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:tarklo/pages/rag_agent_page/desktop/components/rag_generated_questions_tile.dart';
import '../../../../dto/rag/generated_questions_response.dart';
import '../../../../dto/rag/rag_agent_response.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class RagMessageTileMobile extends StatelessWidget {
  final RagAgentResponse message;

  const RagMessageTileMobile({super.key, required this.message});

  String _formatTime(DateTime? utcTime) {
    if (utcTime == null) return '';
    final localTime = utcTime.toLocal();
    return DateFormat('hh:mm a').format(localTime);
  }

  @override
  Widget build(BuildContext context) {
    final isUser = message.agentName == 'user';
    
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            // RAG Agent Avatar
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Tk.mintSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                LucideIcons.sparkle,
                size: 20,
                color: Tk.mintInk,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: isUser
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                // Message Bubble
                Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.75,
                  ),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isUser 
                        ? Tk.cobaltSoft 
                        : Tk.mintSoft,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: isUser 
                          ? const Radius.circular(16) 
                          : const Radius.circular(4),
                      bottomRight: isUser 
                          ? const Radius.circular(4) 
                          : const Radius.circular(16),
                    ),
                    border: Border.all(
                      color: isUser 
                          ? Tk.cobalt.withValues(alpha: 0.2)
                          : Tk.mintInk.withValues(alpha: 0.2),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Agent Name
                      Text(
                        isUser ? 'You' : 'RAG Agent',
                        style: GoogleFonts.lexend(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: isUser 
                              ? Tk.cobalt
                              : Tk.mintInk,
                        ),
                      ),
                      const SizedBox(height: 4),
                      
                      // Message Content
                      Text(
                        message.message,
                        style: GoogleFonts.lexend(
                          fontSize: 14,
                          color: Tk.ink,
                          height: 1.4,
                        ),
                      ),
                      
                      // Generated Questions Component (if present)
                      if (message.data != null) ...[
                        const SizedBox(height: 8),
                        RagGeneratedQuestionsTile(
                          response: message.data as GeneratedQuestionsResponse,
                          bankId: 'd624d970-2bbf-41cc-9ddc-f95358f74cbf',
                        ),
                      ],
                    ],
                  ),
                ),
                
                // Timestamp
                Padding(
                  padding: const EdgeInsets.only(top: 4, left: 8, right: 8),
                  child: Text(
                    _formatTime(message.createdAt),
                    style: GoogleFonts.lexend(
                      fontSize: 10,
                      color: Tk.inkMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            // User Avatar
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Tk.cobaltSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                LucideIcons.userRound,
                size: 20,
                color: Tk.cobalt,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
