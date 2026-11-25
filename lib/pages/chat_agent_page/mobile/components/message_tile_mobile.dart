import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../../dto/agents/agent_response.dart';
import '../../../../dto/agents/assignment_generator_response.dart';
import '../../../../dto/agents/assessor_agent_response.dart';
import 'assignment_generator_tile_mobile.dart';
import 'assessor_agent_tile_mobile.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class MessageTileMobile extends StatelessWidget {
  final AIRawResponse message;

  const MessageTileMobile({super.key, required this.message});

  String _formatTime(DateTime? utcTime) {
    if (utcTime == null) return '';
    final localTime = utcTime.toLocal();
    return DateFormat('hh:mm a').format(localTime);
  }

  @override
  Widget build(BuildContext context) {
    final isUser = message.agentName == 'user';
    
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: Tk.mintSoft,
              child: Icon(
                LucideIcons.sparkle,
                size: 16,
                color: Tk.mintInk,
              ),
            ),
            const SizedBox(width: 8),
          ],
          
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isUser ? Tk.cobaltSoft : Tk.paperSunk,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isUser ? 16 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isUser)
                    Text(
                      'Zuro',
                      style: GoogleFonts.lexend(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Tk.inkMuted,
                      ),
                    ),
                  
                  const SizedBox(height: 4),
                  
                  Text(
                    message.message,
                    style: GoogleFonts.lexend(
                      fontSize: 14,
                      color: Tk.ink,
                    ),
                  ),

                  // Special content for different agent types
                  if (message.agentName == 'assignment_generator_general' ||
                      message.agentName == 'assignment_generator_tailored')
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: AssignmentGeneratorTileMobile(
                        response: AssignmentGeneratorResponse(
                          assignmentId: message.data.assignmentId,
                          title: message.data.title,
                          body: message.data.body,
                          mcqCount: message.data.mcqCount,
                          natCount: message.data.natCount,
                          msqCount: message.data.msqCount,
                          subjectiveCount: message.data.subjectiveCount,
                        ),
                      ),
                    ),

                  if (message.agentName == 'assessor_agent')
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: AssessorAgentTileMobile(
                        response: message.data as AssessorAgentResponse,
                      ),
                    ),

                  const SizedBox(height: 4),
                  
                  Text(
                    _formatTime(message.createdAt),
                    style: GoogleFonts.lexend(
                      fontSize: 10,
                      color: Tk.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          if (isUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: Tk.cobaltSoft,
              child: Icon(
                LucideIcons.userRound,
                size: 16,
                color: Tk.cobaltStrong,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
