import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:go_router/go_router.dart';

import '../../../blocs/rag_agent/rag_agent_bloc.dart';
import '../../../blocs/rag_document/rag_document_bloc.dart';
import '../../../dto/rag/rag_agent_response.dart';
import 'components/rag_message_tile_mobile.dart';
import 'components/document_bottom_sheet.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class RagAgentPageMobile extends StatefulWidget {
  /// TODO: Replace with actual teacher ID
  final String teacherId = '0692d515-1621-44ea-85e7-a41335858ee2';

  /// TODO : Hardcoded data
  final String corpusName = 'my_test_corpus';

  const RagAgentPageMobile({super.key});

  @override
  State<RagAgentPageMobile> createState() => _RagAgentPageMobileState();
}

class _RagAgentPageMobileState extends State<RagAgentPageMobile> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    context.read<RagAgentBloc>().add(
      FetchRagAgentChatHistory(teacherId: widget.teacherId, pageSize: 20),
    );
    context.read<RagDocumentBloc>().add(
      ListCorpusContent(corpusName: widget.corpusName),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(BuildContext context) {
    final text = _textController.text.trim();
    if (text.isNotEmpty) {
      context.read<RagAgentBloc>().add(
        CallRagAgent(teacherId: widget.teacherId, messageString: text),
      );
      _textController.clear();
    }
  }

  void _showDocumentBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DocumentBottomSheet(
        corpusName: widget.corpusName,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          context.go('/teacher-dashboard');
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Tk.paper,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(LucideIcons.arrowLeft, color: Tk.ink),
            onPressed: () => context.go('/teacher-dashboard'),
          ),
          title: Text(
            'Knowledge Based Generation',
            style: GoogleFonts.lexend(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Tk.ink,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(LucideIcons.folderOpen, color: Tk.cobalt),
              onPressed: _showDocumentBottomSheet,
              tooltip: 'Manage Documents',
            ),
          ],
        ),
        body: Column(
          children: [
            // Chat Messages
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: BlocBuilder<RagAgentBloc, RagAgentState>(
                  builder: (context, state) {
                    if (state is RagAgentStateUpdate) {
                      return PagedListView<int, RagAgentResponse>(
                        state: state.state,
                        reverse: true,
                        scrollController: _scrollController,
                        fetchNextPage: () {
                          context.read<RagAgentBloc>().add(
                            FetchRagAgentChatHistory(
                              teacherId: widget.teacherId,
                              pageSize: 20,
                            ),
                          );
                        },
                        builderDelegate: PagedChildBuilderDelegate(
                          itemBuilder: (context, item, index) => 
                              RagMessageTileMobile(message: item),
                          noItemsFoundIndicatorBuilder: (context) => Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  LucideIcons.messageCircle,
                                  size: 64,
                                  color: Tk.ruleStrong,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Start Your Chat',
                                  style: GoogleFonts.bricolageGrotesque(
                                    fontSize: 24,
                                    color: Tk.inkMuted,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Ask questions based on your documents',
                                  style: GoogleFonts.lexend(
                                    fontSize: 16,
                                    color: Tk.ruleStrong,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          firstPageErrorIndicatorBuilder: (context) => Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  LucideIcons.circleAlert,
                                  size: 64,
                                  color: Tk.danger,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Error loading messages',
                                  style: GoogleFonts.lexend(
                                    fontSize: 18,
                                    color: Tk.danger,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    } else if (state is RagAgentFailure) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              LucideIcons.circleAlert,
                              size: 64,
                              color: Tk.danger,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              state.message,
                              style: GoogleFonts.lexend(
                                fontSize: 18,
                                color: Tk.danger,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ),
            // Message Input Area
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Tk.inkMuted.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    // Attachment Button
                    IconButton(
                      onPressed: _showDocumentBottomSheet,
                      icon: const Icon(LucideIcons.paperclip, color: Tk.cobalt),
                      style: IconButton.styleFrom(
                        backgroundColor: Tk.cobalt.withValues(alpha: 0.1),
                        shape: const CircleBorder(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Text Input
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Tk.paperSunk,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: TextField(
                          controller: _textController,
                          style: GoogleFonts.lexend(fontSize: 16),
                          decoration: InputDecoration(
                            hintText: 'Ask about your documents...',
                            hintStyle: GoogleFonts.lexend(
                              color: Tk.inkMuted,
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                          onSubmitted: (_) => _sendMessage(context),
                          maxLines: null,
                          keyboardType: TextInputType.multiline,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Send Button
                    BlocBuilder<RagAgentBloc, RagAgentState>(
                      builder: (context, state) {
                        final isLoading = state is RagAgentStateUpdate &&
                            state.state.isLoading;
                        
                        return IconButton(
                          onPressed: isLoading ? null : () => _sendMessage(context),
                          icon: isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(LucideIcons.send, color: Colors.white),
                          style: IconButton.styleFrom(
                            backgroundColor: isLoading 
                                ? Tk.inkMuted 
                                : Tk.mintInk,
                            shape: const CircleBorder(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
