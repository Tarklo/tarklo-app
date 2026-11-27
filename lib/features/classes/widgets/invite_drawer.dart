import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_cubit.dart';
import 'common.dart';

/// Invite students: the class's join code, big and in mono, with Copy and New code.
Future<void> showInviteDrawer(BuildContext context, {required int classId}) {
  final cubit = context.read<ClassesCubit>();
  return showTkDrawer<void>(
    context,
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: InviteDrawer(classId: classId),
    ),
  );
}

class InviteDrawer extends StatelessWidget {
  const InviteDrawer({super.key, required this.classId});

  final int classId;

  @override
  Widget build(BuildContext context) {
    final klass = context.select<ClassesCubit, ClassSummary?>((c) => c.state.byId(classId));
    return TkDrawerScaffold(
      title: 'Invite students',
      subtitle: klass == null ? null : 'Students enter this code in the app to join ${klass.name}.',
      leading: const _InviteDisc(),
      body: klass == null ? const SizedBox.shrink() : JoinCodePanel(klass: klass),
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [TkButton(label: 'Done', onPressed: () => Navigator.of(context).maybePop())],
      ),
    );
  }
}

class _InviteDisc extends StatelessWidget {
  const _InviteDisc();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(color: tk.cobaltSoft, shape: BoxShape.circle),
      child: Icon(LucideIcons.userPlus, size: 20, color: tk.cobalt),
    );
  }
}

/// The code boxes with Copy code and New code. Used by the invite drawer and the last step of New class.
class JoinCodePanel extends StatefulWidget {
  const JoinCodePanel({super.key, required this.klass, this.showNewCode = true});

  final ClassSummary klass;
  final bool showNewCode;

  @override
  State<JoinCodePanel> createState() => _JoinCodePanelState();
}

class _JoinCodePanelState extends State<JoinCodePanel> {
  bool _copied = false;
  bool _busy = false;
  String? _error;
  Timer? _copiedTimer;

  @override
  void dispose() {
    _copiedTimer?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    await copyJoinCode(context, widget.klass.joinCode);
    if (!mounted) return;
    setState(() => _copied = true);
    _copiedTimer?.cancel();
    _copiedTimer = Timer(const Duration(milliseconds: 1600), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  Future<void> _newCode() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await context.read<ClassesCubit>().newJoinCode(widget.klass.id);
      if (!mounted) return;
      TkToast.show(context, 'New code made. The old one no longer works.');
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = "Couldn't make a new code. Try again.");
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 6),
        Center(child: JoinCodeBoxes(code: widget.klass.joinCode)),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            TkButton(
              label: 'Copy code',
              icon: LucideIcons.copy,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              success: _copied,
              successLabel: 'Copied',
              onPressed: _copy,
            ),
            if (widget.showNewCode)
              TkButton(
                label: 'New code',
                icon: LucideIcons.refreshCw,
                variant: TkButtonVariant.outline,
                size: TkButtonSize.sm,
                busy: _busy,
                busyLabel: 'Making…',
                onPressed: _newCode,
              ),
          ],
        ),
        RevealNotice(message: _error, padding: const EdgeInsets.only(top: 14), onDismiss: () => setState(() => _error = null)),
        const SizedBox(height: 20),
        Text(
          widget.showNewCode
              ? 'A new code stops the old one from working. Students already in ${widget.klass.name} stay in.'
              : 'You can find this code again under Invite students.',
          textAlign: TextAlign.center,
          style: TkType.sans(fontSize: 13, color: tk.inkMuted),
        ),
      ],
    );
  }
}
