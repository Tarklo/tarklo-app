import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/class_detail_cubit.dart';
import '../state/classes_logic.dart';
import '../state/material_opener.dart';
import '../state/student_classes_cubit.dart' show LoadStatus;
import 'common.dart';

/// Materials: files, videos and links from the teacher. Open fetches a file with the student's
/// sign-in; Ask Pilo about it waits on the Pilo service.
class MaterialsTab extends StatelessWidget {
  const MaterialsTab({super.key, required this.materials, required this.onRetry, required this.opener});

  final Section<List<ClassMaterial>> materials;
  final VoidCallback onRetry;
  final MaterialOpener opener;

  @override
  Widget build(BuildContext context) {
    final list = materials.data ?? const <ClassMaterial>[];
    return PaperBox(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
      child: sectionBody(
        loading: materials.status == LoadStatus.loading || materials.idle,
        error: materials.status == LoadStatus.error ? materials.error : null,
        onRetry: onRetry,
        empty: list.isEmpty,
        emptyState: const QuietEmpty(icon: LucideIcons.folderOpen, title: 'No materials yet', body: 'Notes, videos and links from your teacher show up here.'),
        loaded: () => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < list.length; i++)
              TkEntrance(
                key: ValueKey(list[i].id),
                index: i,
                offset: 8,
                child: MaterialRow(material: list[i], first: i == 0, opener: opener),
              ),
          ],
        ),
      ),
    );
  }
}

class MaterialRow extends StatefulWidget {
  const MaterialRow({super.key, required this.material, required this.first, required this.opener});

  final ClassMaterial material;
  final bool first;
  final MaterialOpener opener;

  @override
  State<MaterialRow> createState() => _MaterialRowState();
}

class _MaterialRowState extends State<MaterialRow> {
  bool _opening = false;
  bool _pilo = false;
  String? _error;
  int _errors = 0;

  Future<void> _open() async {
    setState(() {
      _opening = true;
      _error = null;
    });
    try {
      await widget.opener(widget.material);
    } catch (_) {
      if (!mounted) return;
      final m = widget.material;
      setState(() {
        _errors++;
        _error = m.kind == MaterialKind.file ? "Couldn't open ${m.title}. Check your connection and try again." : "Couldn't open this link. Ask your teacher to check it.";
      });
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final m = widget.material;
    final actions = Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        _AskPiloButton(active: _pilo, onPressed: () => setState(() => _pilo = !_pilo)),
        TkButton(
          label: 'Open',
          icon: m.kind == MaterialKind.file ? LucideIcons.download : LucideIcons.externalLink,
          busy: _opening,
          busyLabel: 'Opening…',
          variant: TkButtonVariant.outline,
          size: TkButtonSize.sm,
          onPressed: _open,
        ),
      ],
    );
    final info = Row(
      children: [
        Container(
          width: 38,
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
          child: Icon(materialIcon(m.kind), size: 18, color: tk.inkMuted),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                m.title,
                style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.ink),
              ),
              const SizedBox(height: 2),
              Text(materialMeta(m), style: TkType.sans(fontSize: 12.5, color: tk.inkMuted)),
            ],
          ),
        ),
      ],
    );
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        border: widget.first ? null : Border(top: BorderSide(color: tk.rule)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LayoutBuilder(
            builder: (context, c) => c.maxWidth < 560
                ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [info, const SizedBox(height: 10), actions])
                : Row(
                    children: [
                      Expanded(child: info),
                      const SizedBox(width: 12),
                      actions,
                    ],
                  ),
          ),
          Reveal(
            child: _error == null
                ? null
                : Padding(
                    key: ValueKey(_error),
                    padding: const EdgeInsets.only(top: 8),
                    child: TkShake(trigger: _errors, child: ErrorLine(_error!)),
                  ),
          ),
          Reveal(
            child: !_pilo
                ? null
                : Padding(
                    key: const ValueKey('pilo'),
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PiloMascot(state: MascotState.waiting, size: 34, disc: true),
                        const SizedBox(width: 10),
                        Expanded(
                          child: PiloNotConnected(
                            compact: true,
                            message: "Pilo isn't connected yet, so it can't talk you through ${m.title}. Your teacher can still help: ask them from Doubts.",
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Outline pill with Pilo's spark (marigold-ink on paper), never Lucide's sparkles.
class _AskPiloButton extends StatelessWidget {
  const _AskPiloButton({required this.active, required this.onPressed});

  final bool active;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onPressed,
      semanticLabel: 'Ask Pilo about it',
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: active || s.hovered ? tk.marigoldSoft : tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: tk.ruleStrong, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TkSpark(size: 16, color: tk.marigoldInk),
            const SizedBox(width: 8),
            Text(
              'Ask Pilo about it',
              style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
            ),
          ],
        ),
      ),
    );
  }
}
