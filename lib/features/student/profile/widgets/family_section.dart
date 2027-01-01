// Family: who gets the weekly summary. Adding someone is a step inside the card (not a popup):
// their details, then the 6-character code they enter in Tarklo. Sending the code isn't
// available yet, so the page says so and shows it. Removing asks first.

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../profile_fields.dart';
import '../state/profile_cubit.dart';
import 'profile_parts.dart';

const relations = ['Mother', 'Father', 'Guardian', 'Other'];

String guardianTitle(Guardian g) {
  final name = g.name.trim(), rel = relationLabel(g.relation);
  if (rel.isEmpty) return name;
  if (name.isEmpty) return rel;
  return '$rel · $name';
}

class FamilySection extends StatefulWidget {
  const FamilySection({super.key});

  @override
  State<FamilySection> createState() => _FamilySectionState();
}

enum _Step { list, form, code }

class _FamilySectionState extends State<FamilySection> {
  _Step _step = _Step.list;
  Guardian? _added;
  final _name = TextEditingController();
  final _contact = TextEditingController();
  String _relation = relations.first;
  String? _nameError, _contactError;

  @override
  void dispose() {
    _name.dispose();
    _contact.dispose();
    super.dispose();
  }

  void _go(_Step s) => setState(() => _step = s);

  void _openForm() {
    _name.clear();
    _contact.clear();
    _relation = relations.first;
    _nameError = _contactError = null;
    context.read<ProfileCubit>().clearAddError();
    _go(_Step.form);
  }

  Future<void> _submit() async {
    final name = _name.text.trim(), contact = _contact.text.trim();
    setState(() {
      final f = context.t.student.profile.family.form;
      _nameError = name.isEmpty ? f.nameRequired : null;
      _contactError = contact.isEmpty ? f.contactRequired : (contact.contains('@') || validatePhone(contact) == null ? null : f.contactCheck);
    });
    if (_nameError != null || _contactError != null) return;
    final g = await context.read<ProfileCubit>().addGuardian(name: name, relation: _relation, contact: contact);
    if (!mounted || g == null) return;
    setState(() {
      _added = g;
      _step = _Step.code;
    });
  }

  Future<void> _remove(Guardian g) async {
    final f = context.t.student.profile.family;
    final who = g.name.trim();
    final ok = await confirmTk(
      context,
      title: who.isEmpty ? f.removal.titleThem : f.removal.title(name: who),
      body: f.removal.body,
      confirmLabel: f.list.remove,
      danger: true,
    );
    if (!ok || !mounted) return;
    final done = await context.read<ProfileCubit>().removeGuardian(g.id);
    if (done && mounted) TkToast.show(context, who.isEmpty ? f.removal.toastThey : f.removal.toast(name: who));
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<ProfileCubit>().state;
    final Widget body = switch (_step) {
      _Step.list => _list(context, s),
      _Step.form => _form(context, s),
      _Step.code => _code(context, _added!),
    };
    final f = context.t.student.profile.family.list;
    return SectionBox(
      title: f.title,
      sub: f.sub,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // One step to the next slides 16px in the direction of travel.
          AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 240)),
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(begin: const Offset(.04, 0), end: Offset.zero).animate(CurvedAnimation(parent: a, curve: TkMotion.easeOut)),
                child: child,
              ),
            ),
            layoutBuilder: (current, previous) => Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
            child: KeyedSubtree(key: ValueKey(_step), child: body),
          ),
          const SizedBox(height: 6),
          const RowRule(),
          SavingSwitch(
            field: ProfileField.weeklySummary,
            label: f.weekly,
            help: f.weeklyHelp,
            value: s.settings.family.weeklySummary,
            apply: (s, v) => s.copyWith(family: FamilySettings(weeklySummary: v)),
          ),
        ],
      ),
    );
  }

  Widget _list(BuildContext context, ProfileState s) {
    final tk = context.tk;
    final f = context.t.student.profile.family.list;
    final cubit = context.read<ProfileCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (s.guardiansFailed)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(ProfileCubit.guardiansErrorText, style: TkType.sans(fontSize: 13.5, color: tk.ink)),
                ),
                TkButton(
                  label: context.t.student.profile.shared.tryAgain,
                  icon: LucideIcons.refreshCw,
                  variant: TkButtonVariant.ghost,
                  size: TkButtonSize.sm,
                  onPressed: cubit.retryGuardians,
                ),
              ],
            ),
          )
        else if (s.guardians.isEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(f.noOne, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
          ),
        for (final g in s.guardians) ...[_GuardianRow(guardian: g, busy: s.removing.contains(g.id), error: s.removeErrors[g.id], onRemove: () => _remove(g)), const RowRule()],
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: tk.paperSunk, shape: BoxShape.circle),
                child: Icon(LucideIcons.plus, size: 16, color: tk.ink),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      f.addTitle,
                      style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.ink),
                    ),
                    Text(f.addHelp, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                  ],
                ),
              ),
              TkButton(label: f.add, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: _openForm),
            ],
          ),
        ),
      ],
    );
  }

  Widget _form(BuildContext context, ProfileState s) {
    final tk = context.tk;
    final f = context.t.student.profile.family.form;
    return FocusTraversalGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            f.title,
            style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
          ),
          const SizedBox(height: 10),
          Text(
            f.who,
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final r in relations) TkChoiceChip(label: relationLabel(r), selected: r == _relation, onTap: () => setState(() => _relation = r))],
          ),
          const SizedBox(height: 12),
          TkTextField(
            label: f.theirName,
            controller: _name,
            autofocus: true,
            error: _nameError,
            textInputAction: TextInputAction.next,
            onChanged: (_) {
              if (_nameError != null) setState(() => _nameError = null);
            },
          ),
          const SizedBox(height: 10),
          TkTextField(
            label: f.phoneOrEmail,
            controller: _contact,
            hint: '+91',
            error: _contactError ?? s.addError,
            keyboardType: TextInputType.emailAddress,
            onChanged: (_) {
              if (_contactError != null) setState(() => _contactError = null);
              context.read<ProfileCubit>().clearAddError();
            },
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 14),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 8,
            runSpacing: 8,
            children: [
              TkButton(label: f.cancel, variant: TkButtonVariant.ghost, onPressed: s.adding ? null : () => _go(_Step.list)),
              TkButton(label: f.addGetCode, busy: s.adding, busyLabel: f.adding, onPressed: _submit),
            ],
          ),
        ],
      ),
    );
  }

  Widget _code(BuildContext context, Guardian g) {
    final tk = context.tk;
    final f = context.t.student.profile.family.code;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(LucideIcons.check, size: 18, color: tk.mintInk),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                f.added(title: guardianTitle(g)),
                style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _CodeChip(code: g.code, big: true),
        const SizedBox(height: 10),
        Text(f.askEnter, style: TkType.sans(fontSize: 15, color: tk.ink)),
        const SizedBox(height: 4),
        Text(
          g.contact.trim().isEmpty ? f.cantSendThem : f.cantSend(contact: g.contact.trim()),
          style: TkType.sans(fontSize: 13.5, color: tk.inkMuted),
        ),
        const SizedBox(height: 14),
        TkButton(label: f.done, variant: TkButtonVariant.outline, onPressed: () => _go(_Step.list)),
      ],
    );
  }
}

class _GuardianRow extends StatelessWidget {
  const _GuardianRow({required this.guardian, required this.busy, required this.onRemove, this.error});

  final Guardian guardian;
  final bool busy;
  final String? error;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final g = guardian;
    final f = context.t.student.profile.family.list;
    final name = g.name.trim().isEmpty ? g.relation : g.name;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: tk.paperSunk, shape: BoxShape.circle),
                child: Text(
                  initialsOf(name.split(' ').first, name.split(' ').length > 1 ? name.split(' ').last : ''),
                  style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      guardianTitle(g),
                      style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.ink),
                    ),
                    if (g.contact.trim().isNotEmpty) Text(g.contact, style: TkType.mono(fontSize: 13, color: tk.inkMuted)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              TkButton(label: f.remove, variant: TkButtonVariant.outline, size: TkButtonSize.sm, busy: busy, busyLabel: f.removing, onPressed: onRemove),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 52),
            child: g.linked
                ? Align(
                    alignment: Alignment.centerLeft,
                    child: TkPill(label: f.linked, icon: LucideIcons.check, tone: TkTone.mint),
                  )
                : Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      TkPill(label: f.waitingCode, icon: LucideIcons.hourglass),
                      _CodeChip(code: g.code),
                      Text(f.askEnter, style: TkType.sans(fontSize: 12.5, color: tk.inkMuted)),
                    ],
                  ),
          ),
          if (error != null) ...[
            const SizedBox(height: 6),
            TkShake(
              trigger: error,
              child: Padding(
                padding: const EdgeInsets.only(left: 52),
                child: Row(
                  children: [
                    Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(error!, style: TkType.sans(fontSize: 13, color: tk.danger)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// The code in mono on cobalt-soft, with a copy button.
class _CodeChip extends StatelessWidget {
  const _CodeChip({required this.code, this.big = false});

  final String code;
  final bool big;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: EdgeInsets.fromLTRB(big ? 14 : 8, big ? 6 : 1, 2, big ? 6 : 1),
      decoration: BoxDecoration(color: tk.actionSoft, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SelectableText(
            code,
            style: TkType.mono(fontSize: big ? 26 : 13, fontWeight: FontWeight.w600, color: tk.actionInk).copyWith(letterSpacing: big ? 4 : 1.5),
          ),
          const SizedBox(width: 4),
          TkIconButton(
            icon: LucideIcons.copy,
            label: context.t.student.profile.family.code.copy,
            color: tk.actionInk,
            size: big ? 34 : 26,
            onPressed: () {
              Clipboard.setData(ClipboardData(text: code));
              TkToast.show(context, context.t.student.profile.family.code.copied);
            },
          ),
        ],
      ),
    );
  }
}
