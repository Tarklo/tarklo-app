import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tarklo/dto/rag/rag_agent_response.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../blocs/rag_agent/rag_agent_bloc.dart';
import '../../../blocs/rag_document/rag_document_bloc.dart';
import '../../../constants/app_constants.dart';
import '../../../repositories/ai/rag_agent_repository.dart';
import 'components/rag_message_tile.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class RagAgentPageDesktop extends StatefulWidget {
  /// TODO: Replace with actual teacher ID
  final String teacherId = '0692d515-1621-44ea-85e7-a41335858ee2';

  /// TODO : Hardcoded data
  final String corpusName = 'my_test_corpus';

  const RagAgentPageDesktop({super.key});

  @override
  State<RagAgentPageDesktop> createState() => _RagAgentPageDesktopState();
}

class _RagAgentPageDesktopState extends State<RagAgentPageDesktop> {
  final TextEditingController _textController = TextEditingController();
  Timer? _refreshTimer;

  final Map<String, (Color, Color)> _statusColors = {
    'completed': (Tk.mintSoft, Tk.mintInk),
    'error': (Tk.dangerSoft, Tk.danger),
    'pending': (Tk.cobaltSoft, Tk.cobalt),
    'failed': (Tk.paperSunk, Tk.inkMuted),
  };

  @override
  void initState() {
    context.read<RagAgentBloc>().add(
      FetchRagAgentChatHistory(teacherId: widget.teacherId, pageSize: 20),
    );
    context.read<RagDocumentBloc>().add(
      ListCorpusContent(corpusName: widget.corpusName),
    );
    _startPeriodicRefresh();
    super.initState();
  }

  void _startPeriodicRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      final state = context.read<RagDocumentBloc>().state;
      if (state is RagListCorpusContentSuccess) {
        context.read<RagDocumentBloc>().add(
          ListCorpusContent(corpusName: widget.corpusName, async: true),
        );
      }
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _textController.dispose();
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

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaledBox(
      width: AppConstants.desktopScaleWidth,
      child: Scaffold(
        backgroundColor: Tk.paper,
        body: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 100, vertical: 50),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Hero(
                    tag: 'rag_agent',
                    child: AutoSizeText(
                      "Knowledge Based Generation",
                      maxLines: 2,
                      minFontSize: 80,
                      style: GoogleFonts.bricolageGrotesque(
                        fontSize: 80,
                        color: Tk.ink,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                Row(
                  spacing: 40,
                  children: [
                    Expanded(
                      flex: 8,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Tk.paperSunk,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          children: [
                            // Paginated Chat Messages List
                            SizedBox(
                              height: 580,
                              child: BlocBuilder<RagAgentBloc, RagAgentState>(
                                builder: (context, state) {
                                  if (state is RagAgentStateUpdate) {
                                    return PagedListView<int, RagAgentResponse>(
                                      state: state.state,
                                      reverse: true,
                                      fetchNextPage: () {
                                        context.read<RagAgentBloc>().add(
                                          FetchRagAgentChatHistory(
                                            teacherId: widget.teacherId,
                                            pageSize: 20,
                                          ),
                                        );
                                      },
                                      builderDelegate:
                                          PagedChildBuilderDelegate(
                                            itemBuilder:
                                                (context, item, index) =>
                                                    RagMessageTile(
                                                      message: item,
                                                    ),
                                            noItemsFoundIndicatorBuilder:
                                                (context) => Center(
                                                  child: Text(
                                                    'Start Your Chat',
                                                    style: GoogleFonts.bricolageGrotesque(
                                                      fontSize: 38,
                                                      color: Tk.inkMuted,
                                                    ),
                                                  ),
                                                ),
                                            firstPageErrorIndicatorBuilder:
                                                (context) => Center(
                                                  child: Text(
                                                    'Error loading messages',
                                                  ),
                                                ),
                                          ),
                                    );
                                  } else if (state is RagAgentFailure) {
                                    return Center(child: Text(state.message));
                                  }
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                },
                              ),
                            ),
                            // Message Input
                            Padding(
                              padding: const EdgeInsets.only(top: 16.0),
                              child: Row(
                                spacing: 15,
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(30),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Tk.inkMuted.withValues(
                                              alpha: 0.4,
                                            ),
                                            blurRadius: 10,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: TextField(
                                        controller: _textController,
                                        style: GoogleFonts.lexend(
                                          fontSize: 16,
                                          color: Tk.ink,
                                        ),
                                        decoration: const InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                            horizontal: 25,
                                            vertical: 20,
                                          ),
                                          fillColor: Colors.white,
                                          filled: true,
                                          hintText: 'Type your message...',
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(30),
                                            ),
                                            borderSide: BorderSide.none,
                                          ),
                                        ),
                                        onSubmitted: (_) =>
                                            _sendMessage(context),
                                      ),
                                    ),
                                  ),
                                  // IconButton(
                                  //   padding: const EdgeInsets.all(20.0),
                                  //   style: IconButton.styleFrom(
                                  //     backgroundColor: Tk.cobaltSoft,
                                  //     shape: const CircleBorder(),
                                  //   ),
                                  //   icon: const Icon(LucideIcons.paperclip, color: Tk.cobalt),
                                  //   tooltip: 'Attach PDF URL',
                                  //   onPressed: _showFileUrlDialog,
                                  // ),
                                  BlocBuilder<RagAgentBloc, RagAgentState>(
                                    builder: (context, state) {
                                      return IconButton(
                                        padding: const EdgeInsets.all(20.0),
                                        style: IconButton.styleFrom(
                                          backgroundColor: Tk.mintSoft,
                                          shape: CircleBorder(),
                                        ),
                                        icon:
                                            (state is RagAgentStateUpdate &&
                                                state.state.isLoading)
                                            ? Center(
                                                child: SizedBox(
                                                  width: 24,
                                                  height: 24,
                                                  child:
                                                      CircularProgressIndicator(
                                                        color: Tk.mintInk,
                                                        strokeWidth: 1.7,
                                                      ),
                                                ),
                                              )
                                            : const Icon(
                                                LucideIcons.send,
                                                color: Tk.mintInk,
                                              ),
                                        onPressed:
                                            (state is! RagAgentStateUpdate ||
                                                (state.state.isLoading))
                                            ? () {}
                                            : () => _sendMessage(context),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Tk.paperSunk,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: SizedBox(
                          height: 650,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              AutoSizeText(
                                "Documents",
                                maxLines: 2,
                                minFontSize: 40,
                                style: GoogleFonts.bricolageGrotesque(
                                  fontSize: 40,
                                  color: Tk.ink,
                                ),
                              ),
                              const SizedBox(height: 20),
                              AutoSizeText(
                                "This is a RAG Agent that can answer questions based on the provided context.",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.lexend(
                                  fontSize: 20,
                                  color: Tk.inkMuted,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Expanded(
                                child: BlocConsumer<RagDocumentBloc, RagDocumentState>(
                                  listener: (context, state) {
                                    if (state is RagAddCorpusDocumentSuccess) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Document added successfully! Please refresh documents to see it.',
                                          ),
                                        ),
                                      );
                                    } else if (state
                                        is RagDeleteCorpusDocumentSuccess) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Document deleted successfully!',
                                          ),
                                        ),
                                      );
                                      context.read<RagDocumentBloc>().add(
                                        ListCorpusContent(
                                          corpusName: widget.corpusName,
                                        ),
                                      );
                                    } else if (state is RagDocumentFailure) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Error: ${state.message}',
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  builder: (context, state) {
                                    if (state is RagDocumentFailure) {
                                      return Center(child: Text(state.message));
                                    } else if (state
                                        is RagListCorpusContentSuccess) {
                                      final docs =
                                          state.response?.documents ?? [];
                                      if (docs.isEmpty) {
                                        return const Center(
                                          child: Text('No documents found.'),
                                        );
                                      }
                                      return ListView.separated(
                                        itemCount: docs.length,
                                        separatorBuilder: (_, _) =>
                                            const Divider(),
                                        itemBuilder: (context, idx) {
                                          final doc = docs[idx];
                                          return Container(
                                            padding: const EdgeInsets.all(12.0),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Tk.inkMuted.withValues(
                                                    alpha: 0.2,
                                                  ),
                                                  blurRadius: 5,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: Row(
                                              spacing: 12,
                                              children: [
                                                const Icon(
                                                  LucideIcons.file,
                                                  color: Tk.cobalt,
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        doc.displayName,
                                                        style: const TextStyle(
                                                          fontSize: 16,
                                                        ),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      Text(
                                                        'Uploaded: ${DateTime.parse(doc.createdAt).toLocal().toString()}',
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: const TextStyle(
                                                          fontSize: 12,
                                                          color: Tk.inkMuted,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Chip(
                                                  label: Text(
                                                    doc.status,
                                                    style: GoogleFonts.lexend(
                                                      fontSize: 12,
                                                      color:
                                                          _statusColors[doc
                                                                  .status]
                                                              ?.$2 ??
                                                          Tk.ink,
                                                    ),
                                                  ),
                                                  backgroundColor:
                                                      _statusColors[doc.status]
                                                          ?.$1,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16,
                                                        ),
                                                  ),
                                                  side: BorderSide.none,
                                                ),
                                                // View Document Button
                                                IconButton(
                                                  padding: const EdgeInsets.all(
                                                    14.0,
                                                  ),
                                                  style: IconButton.styleFrom(
                                                    backgroundColor:
                                                        Tk.cobaltSoft,
                                                    shape: const CircleBorder(),
                                                  ),
                                                  icon: const Icon(
                                                    LucideIcons.eye,
                                                    color: Tk.cobalt,
                                                  ),
                                                  tooltip: 'View Document',
                                                  onPressed: () async {
                                                    try {
                                                      final repo =
                                                          RagAgentRepository();
                                                      final url = await repo.getFileUrl(id: doc.fileId);
                                                      if (url != null) {
                                                        final url0 = Uri.parse(
                                                          url,
                                                        );
                                                        if (!await launchUrl(
                                                          url0,
                                                        )) {
                                                          throw Exception(
                                                            'Could not launch $url0',
                                                          );
                                                        }
                                                      } else {
                                                        ScaffoldMessenger.of(
                                                          context,
                                                        ).showSnackBar(
                                                          const SnackBar(
                                                            content: Text(
                                                              'No URL found for this document.',
                                                            ),
                                                          ),
                                                        );
                                                      }
                                                    } catch (e) {
                                                      ScaffoldMessenger.of(
                                                        context,
                                                      ).showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            'Failed to open document: $e',
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                ),
                                                IconButton(
                                                  padding: const EdgeInsets.all(
                                                    14.0,
                                                  ),
                                                  style: IconButton.styleFrom(
                                                    backgroundColor:
                                                        Tk.dangerSoft,
                                                    shape: const CircleBorder(),
                                                  ),
                                                  icon: const Icon(
                                                    LucideIcons.trash2,
                                                    color: Tk.danger,
                                                  ),
                                                  tooltip: 'Delete Document',
                                                  onPressed: () async {
                                                    final confirm = await showDialog<bool>(
                                                      context: context,
                                                      builder: (context) => AlertDialog(
                                                        title: const Text(
                                                          'Delete Document',
                                                        ),
                                                        content: Text(
                                                          'Are you sure you want to delete "${doc.displayName}"?',
                                                        ),
                                                        actions: [
                                                          TextButton(
                                                            onPressed: () =>
                                                                Navigator.of(
                                                                  context,
                                                                ).pop(false),
                                                            child: const Text(
                                                              'Cancel',
                                                            ),
                                                          ),
                                                          TextButton(
                                                            onPressed: () =>
                                                                Navigator.of(
                                                                  context,
                                                                ).pop(true),
                                                            child: const Text(
                                                              'Delete',
                                                              style: TextStyle(
                                                                color:
                                                                    Tk.danger,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                    if (confirm == true) {
                                                      context
                                                          .read<
                                                            RagDocumentBloc
                                                          >()
                                                          .add(
                                                            DeleteCorpusDocument(
                                                              id: doc.fileId,
                                                              corpusName: widget
                                                                  .corpusName,
                                                            ),
                                                          );
                                                    }
                                                  },
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    } else {
                                      return const Center(
                                        child: CircularProgressIndicator(),
                                      );
                                    }
                                  },
                                ),
                              ),
                              // Add button to refresh the document list
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 12.0),
                                    child: FilledButton.tonal(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Tk.coralSoft,
                                        foregroundColor: Tk.ink,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 20,
                                          horizontal: 24,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                        ),
                                      ),
                                      onPressed: () async {
                                        final PlatformFile? selectedFile =
                                            await FilePicker.pickFile(
                                              type: FileType.custom,
                                              allowedExtensions: ['pdf'],
                                            );

                                        if (selectedFile != null) {
                                          context.read<RagDocumentBloc>().add(
                                            AddCorpusDocument(
                                              corpusName: widget.corpusName,
                                              file: selectedFile,
                                            ),
                                          );
                                        } else {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text('No file selected'),
                                            ),
                                          );
                                        }
                                      },
                                      child: Row(
                                        spacing: 10,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            LucideIcons.plus,
                                            color: Tk.coralInk,
                                          ),
                                          Text(
                                            'Add Documents',
                                            style: GoogleFonts.lexend(
                                              fontSize: 16,
                                              color: Tk.coralInk,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 12.0),
                                    child: FilledButton.tonal(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Tk.cobaltSoft,
                                        foregroundColor: Tk.ink,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 20,
                                          horizontal: 24,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
                                        context.read<RagDocumentBloc>().add(
                                          ListCorpusContent(
                                            corpusName: widget.corpusName,
                                            async: true,
                                          ),
                                        );
                                        _startPeriodicRefresh(); // Reset timer on manual refresh
                                      },
                                      child: Row(
                                        spacing: 10,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            LucideIcons.refreshCw,
                                            color: Tk.cobalt,
                                          ),
                                          Text(
                                            'Refresh Documents',
                                            style: GoogleFonts.lexend(
                                              fontSize: 16,
                                              color: Tk.cobalt,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
