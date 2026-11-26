import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../ui/ui.dart';
import '../state/home_copy.dart';
import 'answer_stack.dart';
import 'home_parts.dart';

/// The cobalt Next-up block: one clear next action with a time estimate, and the stack of
/// answer sheets that fans out on hover. With [nextUp] null it says there is nothing to mark.
class NextUpBlock extends StatefulWidget {
  const NextUpBlock({super.key, required this.nextUp, required this.onLater, required this.width});

  final NextUp? nextUp;
  final VoidCallback onLater;

  /// The block's width, from the bento. The sheet stack shows when there is room beside the copy.
  final double width;

  @override
  State<NextUpBlock> createState() => _NextUpBlockState();
}

class _NextUpBlockState extends State<NextUpBlock> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final n = widget.nextUp;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: _StackBlock(
        width: widget.width,
        stack: AnswerStack(sample: n?.sample, className: n?.className ?? '', fanned: _hover, face: n == null ? SheetFace.allMarked : SheetFace.answer),
        copy: n == null ? _NothingToMark(titleSize: _titleSize(widget.width)) : _NextUpCopy(nextUp: n, onLater: widget.onLater, titleSize: _titleSize(widget.width)),
      ),
    );
  }
}

class _NextUpCopy extends StatelessWidget {
  const _NextUpCopy({required this.nextUp, required this.onLater, required this.titleSize});

  final NextUp nextUp;
  final double titleSize;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final waiting = nextUpWaiting(nextUp);
    final where = nextUpContext(nextUp);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TkOverline(nextUpOverline(nextUp), color: tk.onCobalt),
        const SizedBox(height: 10),
        Text(
          nextUpTitle(nextUp),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: TkType.display(fontSize: titleSize, color: tk.onCobalt).copyWith(height: 46 / 44),
        ),
        const SizedBox(height: 8),
        if (where.isNotEmpty)
          Text(
            where,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TkType.sans(fontSize: 15, color: tk.onCobalt).copyWith(height: 24 / 15),
          ),
        const SizedBox(height: TkSize.space4),
        if (waiting.isNotEmpty) ...[
          Row(
            children: [
              Icon(LucideIcons.fileText, size: 16, color: tk.onCobalt),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  waiting,
                  style: TkType.sans(fontSize: 14, color: tk.onCobalt).copyWith(height: 20 / 14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
        ],
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            OnBlockButton(label: 'Start marking', icon: LucideIcons.penLine, ink: tk.onCobalt, ground: tk.cobalt, onPressed: () => context.go(markingRoute(nextUp))),
            OnBlockButton(label: 'Later', style: OnBlockButtonStyle.outline, ink: tk.onCobalt, ground: tk.cobalt, onPressed: onLater),
          ],
        ),
      ],
    );
  }
}

class _NothingToMark extends StatelessWidget {
  const _NothingToMark({required this.titleSize});

  final double titleSize;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TkOverline('Up next', color: tk.onCobalt),
        const SizedBox(height: 10),
        Text(
          'Nothing to mark.',
          style: TkType.display(fontSize: titleSize, color: tk.onCobalt).copyWith(height: 46 / 44),
        ),
        const SizedBox(height: 8),
        Text(
          "Every hand-in that's due has been marked. New ones land here once they're due.",
          style: TkType.sans(fontSize: 15, color: tk.onCobalt).copyWith(height: 24 / 15),
        ),
        const SizedBox(height: 22),
        OnBlockButton(label: 'Set new work', icon: LucideIcons.plus, ink: tk.onCobalt, ground: tk.cobalt, onPressed: () => context.go('/assignments/new')),
      ],
    );
  }
}

/// The block headline: 44px, or 34px when the block is phone-narrow.
double _titleSize(double blockWidth) => blockWidth < 500 ? 34 : 44;

/// A teacher with no classes yet: the whole bento is this one cobalt block.
class FirstClassBlock extends StatelessWidget {
  const FirstClassBlock({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final titleSize = _titleSize(width);
    return _StackBlock(
      width: width,
      maxCopyWidth: 460,
      stack: const AnswerStack(face: SheetFace.blank),
      copy: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          TkOverline('Getting started', color: tk.onCobalt),
          const SizedBox(height: 10),
          Text(
            'Start with your first class.',
            style: TkType.display(fontSize: titleSize, color: tk.onCobalt).copyWith(height: 46 / 44),
          ),
          const SizedBox(height: 8),
          Text(
            "Create a class and share its join code. Once your students hand work in, today's marking, tomorrow's timetable and who needs a hand all show up here.",
            style: TkType.sans(fontSize: 15, color: tk.onCobalt).copyWith(height: 24 / 15),
          ),
          const SizedBox(height: 22),
          OnBlockButton(label: 'Create a class', icon: LucideIcons.plus, ink: tk.onCobalt, ground: tk.cobalt, onPressed: () => context.go('/classes')),
        ],
      ),
    );
  }
}

/// A cobalt block with copy on the left and the sheet stack on the right when [width] leaves
/// room for both (copy at least 320px wide). At least 332px tall while the stack shows.
class _StackBlock extends StatelessWidget {
  const _StackBlock({required this.width, required this.stack, required this.copy, this.maxCopyWidth = 360});

  final double width;
  final Widget stack;
  final Widget copy;
  final double maxCopyWidth;

  // The back sheet leans about 50px left of the stack, so the copy stops short of it.
  static const _stackRight = 36.0, _stackTop = 30.0, _pad = 28.0, _between = 50.0;

  @override
  Widget build(BuildContext context) {
    final room = width - _pad - _between - AnswerStack.size.width - _stackRight;
    final showStack = room >= 320;
    final copyWidth = showStack ? math.min(maxCopyWidth, room) : width - 2 * _pad;
    return TkBlock(
      color: context.tk.cobalt,
      padding: EdgeInsets.zero,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: showStack ? 332 : 0),
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            if (showStack) Positioned(right: _stackRight, top: _stackTop, child: stack),
            // Padding, not a SizedBox, narrows the copy: the bento row measures its height through
            // intrinsics, and a SizedBox would measure the copy at the block's full width.
            Padding(padding: EdgeInsets.fromLTRB(_pad, _pad, math.max(_pad, width - _pad - copyWidth), _pad), child: copy),
          ],
        ),
      ),
    );
  }
}
