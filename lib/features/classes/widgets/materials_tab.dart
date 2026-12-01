import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../state/file_saver.dart';
import '../state/load_status.dart';
import '../state/materials_cubit.dart';
import 'common.dart';

/// Materials: files, videos and links the class's students see in their Materials tab, with who
/// added each and when. Add opens a form in place (a link, a video link, or a file to upload);
/// Delete asks first.
class MaterialsTab extends StatefulWidget {
  const MaterialsTab({super.key, required this.klass});

  final ClassSummary klass;

  @override
  State<MaterialsTab> createState() => _MaterialsTabState();
}

class _MaterialsTabState extends State<MaterialsTab> {
  bool _adding = false;

  Future<void> _delete(ClassMaterial m) async {
    final ok = await confirmTk(
      context,
      title: context.t.classes.materials.deleteTitle(title: m.title),
      body: context.t.classes.materials.deleteBody(name: widget.klass.name),
      confirmLabel: context.t.classes.materials.delete,
      danger: true,
    );
    if (!ok || !mounted) return;
    await context.read<MaterialsCubit>().delete(m.id);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.materials;
    final state = context.watch<MaterialsCubit>().state;
    final cubit = context.read<MaterialsCubit>();
    switch (state.status) {
      case LoadStatus.loading:
        return TkLoading(label: l.loading);
      case LoadStatus.error:
        return TkErrorState(message: state.error ?? '', onRetry: cubit.load);
      case LoadStatus.loaded:
        break;
    }
    final form = SmoothSize(
      duration: TkMotion.of(context, const Duration(milliseconds: 260)),
      child: _adding
          ? Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _AddForm(classId: widget.klass.id, onDone: () => setState(() => _adding = false)),
            )
          : const SizedBox(width: double.infinity),
    );
    if (state.items.isEmpty && !_adding) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RevealNotice(message: state.notice, onDismiss: cubit.dismissNotice),
          TkEmptyState(
            art: Icon(LucideIcons.paperclip, size: 28, color: tk.inkMuted),
            title: l.noneTitle,
            body: l.noneBody(name: widget.klass.name),
            action: TkButton(label: l.add, icon: LucideIcons.plus, variant: TkButtonVariant.outline, onPressed: () => setState(() => _adding = true)),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 10,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l.seenIn, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
            if (!_adding) TkButton(label: l.add, icon: LucideIcons.plus, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: () => setState(() => _adding = true)),
          ],
        ),
        const SizedBox(height: 14),
        form,
        RevealNotice(message: state.notice, onDismiss: cubit.dismissNotice),
        for (var i = 0; i < state.items.length; i++)
          StaggerRise(
            key: ValueKey(state.items[i].id),
            index: i,
            child: _MaterialRow(material: state.items[i], onDelete: () => _delete(state.items[i])),
          ),
      ],
    );
  }
}

IconData _kindIcon(MaterialKind k) => switch (k) {
  MaterialKind.file => LucideIcons.fileText,
  MaterialKind.video => LucideIcons.video,
  MaterialKind.link => LucideIcons.link,
};

String _size(int bytes) {
  if (bytes >= 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  if (bytes >= 1024) return '${(bytes / 1024).round()} KB';
  return '$bytes B';
}

class _MaterialRow extends StatefulWidget {
  const _MaterialRow({required this.material, required this.onDelete});

  final ClassMaterial material;
  final VoidCallback onDelete;

  @override
  State<_MaterialRow> createState() => _MaterialRowState();
}

class _MaterialRowState extends State<_MaterialRow> {
  bool _hover = false;
  bool _busy = false;

  Future<void> _open() async {
    final m = widget.material;
    final l = context.t.classes.materials;
    final upload = m.upload;
    if (m.kind == MaterialKind.file && upload != null) {
      setState(() => _busy = true);
      try {
        final bytes = await context.read<TarkloApi>().uploads.download(upload.id);
        await saveBytesFile(upload.name.isEmpty ? m.title : upload.name, bytes, mimeType: upload.mimeType.isEmpty ? 'application/octet-stream' : upload.mimeType);
        if (mounted) TkToast.show(context, l.downloaded(file: upload.name.isEmpty ? m.title : upload.name), icon: LucideIcons.download);
      } catch (_) {
        if (mounted) TkToast.show(context, l.downloadFailed, icon: LucideIcons.circleAlert);
      } finally {
        if (mounted) setState(() => _busy = false);
      }
      return;
    }
    final uri = Uri.tryParse(m.url);
    if (uri == null || !await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) TkToast.show(context, l.openFailed, icon: LucideIcons.circleAlert);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.materials;
    final m = widget.material;
    final meta = [
      m.author.name,
      tkDate(m.createdAt.toLocal()),
      if (m.upload != null && m.upload!.sizeBytes > 0) _size(m.upload!.sizeBytes),
      if (m.kind != MaterialKind.file && m.url.isNotEmpty) Uri.tryParse(m.url)?.host ?? '',
    ].where((s) => s.isNotEmpty).join(' · ');
    final isFile = m.kind == MaterialKind.file;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _hover ? tk.ruleStrong : tk.rule, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(12)),
              child: Icon(_kindIcon(m.kind), size: 19, color: tk.inkMuted),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    m.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    meta,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            TkIconButton(
              icon: _busy ? LucideIcons.loaderCircle : (isFile ? LucideIcons.download : LucideIcons.externalLink),
              label: isFile ? l.download(title: m.title) : l.open(title: m.title),
              onPressed: _busy ? null : _open,
            ),
            TkMenu(
              width: 200,
              items: [TkMenuItem(label: l.delete, icon: LucideIcons.trash2, danger: true, onTap: widget.onDelete)],
              builder: (context, open, isOpen) => TkIconButton(
                icon: LucideIcons.ellipsis,
                label: l.options(title: m.title),
                active: isOpen,
                onPressed: open,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Add a link, a video link, or a file (uploaded for the class's members).
class _AddForm extends StatefulWidget {
  const _AddForm({required this.classId, required this.onDone});

  final int classId;
  final VoidCallback onDone;

  @override
  State<_AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<_AddForm> {
  final _title = TextEditingController();
  final _url = TextEditingController();
  MaterialKind _kind = MaterialKind.link;
  PickedFile? _file;
  bool _busy = false;
  String? _titleError;
  String? _urlError;
  String? _fileError;
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _url.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    setState(() => _fileError = null);
    final PlatformFile? picked;
    try {
      picked = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['pdf', 'png', 'jpg', 'jpeg', 'webp', 'heic'],
        dialogTitle: context.t.classes.materials.pickTitle,
      );
    } catch (_) {
      if (mounted) setState(() => _fileError = context.t.classes.materials.openFileFailed);
      return;
    }
    if (picked == null || !mounted) return;
    final List<int> bytes;
    try {
      bytes = await picked.readAsBytes();
    } catch (_) {
      if (mounted) setState(() => _fileError = context.t.classes.materials.readFileFailed);
      return;
    }
    if (!mounted) return;
    final problem = fileProblem(picked.name, bytes.length);
    setState(() {
      _fileError = problem;
      _file = problem == null ? PickedFile(name: picked!.name, bytes: bytes) : null;
      if (problem == null && _title.text.trim().isEmpty) _title.text = titleFromFileName(picked!.name);
    });
  }

  Future<void> _add() async {
    final title = _title.text.trim();
    final isFile = _kind == MaterialKind.file;
    final l = context.t.classes.materials;
    setState(() {
      _titleError = title.isEmpty ? l.titleRequired : null;
      _urlError = isFile ? null : linkProblem(_url.text);
      _fileError = isFile && _file == null ? l.fileRequired : _fileError;
      _error = null;
    });
    if (_titleError != null || _urlError != null || (isFile && _file == null)) return;
    setState(() => _busy = true);
    final cubit = context.read<MaterialsCubit>();
    final error = isFile ? await cubit.addFile(title: title, file: _file!) : await cubit.addLink(title: title, kind: _kind, url: _url.text);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
    });
    if (error == null) {
      TkToast.show(context, l.added(title: title));
      widget.onDone();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.materials;
    final isFile = _kind == MaterialKind.file;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tk.ruleStrong, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TkTabs<MaterialKind>(
              dense: true,
              selected: _kind,
              onChanged: (k) => setState(() {
                _kind = k;
                _urlError = null;
                _fileError = null;
              }),
              tabs: [
                TkTab(value: MaterialKind.link, label: l.tabLink, icon: LucideIcons.link),
                TkTab(value: MaterialKind.video, label: l.tabVideo, icon: LucideIcons.video),
                TkTab(value: MaterialKind.file, label: l.tabFile, icon: LucideIcons.fileText),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TkTextField(label: l.title, controller: _title, hint: l.titleHint, error: _titleError, autofocus: true, dense: true),
          const SizedBox(height: 10),
          if (!isFile)
            TkTextField(
              label: _kind == MaterialKind.video ? l.videoLink : l.tabLink,
              controller: _url,
              hint: 'https://',
              error: _urlError,
              keyboardType: TextInputType.url,
              mono: true,
              dense: true,
              onSubmitted: (_) => _add(),
            )
          else
            Wrap(
              spacing: 10,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TkButton(
                  label: _file == null ? l.chooseFile : l.chooseAnother,
                  icon: LucideIcons.paperclip,
                  variant: TkButtonVariant.outline,
                  size: TkButtonSize.sm,
                  onPressed: _busy ? null : _pick,
                ),
                if (_file != null)
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: _file!.name),
                        TextSpan(
                          text: '  ${_size(_file!.bytes.length)}',
                          style: TkType.mono(fontSize: 12, color: tk.inkMuted),
                        ),
                      ],
                    ),
                    style: TkType.sans(fontSize: 13, color: tk.ink),
                  )
                else
                  Text(l.fileHelp, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                if (_fileError != null) Text(_fileError!, style: TkType.sans(fontSize: 13, color: tk.danger)),
              ],
            ),
          if (_error != null) ...[const SizedBox(height: 10), InlineNotice(message: _error!)],
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.end,
            children: [
              TkButton(label: l.cancel, variant: TkButtonVariant.ghost, size: TkButtonSize.sm, onPressed: _busy ? null : widget.onDone),
              TkButton(
                label: l.addBtn,
                icon: LucideIcons.plus,
                variant: TkButtonVariant.outline,
                size: TkButtonSize.sm,
                busy: _busy,
                busyLabel: isFile ? l.uploading : l.adding,
                onPressed: _add,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
