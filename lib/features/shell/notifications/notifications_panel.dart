// The bell's panel (tarklo-design wireframes/desktop/common/notifications.html): a title
// with how many are new, Mark all read, help and settings; tabs for All, Needs you (To do) and
// From Folio (From Doodle); the list grouped by day; See older and Quiet until 7 am underneath. The ?
// button swaps the list for "What these mean".

import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'notification_look.dart';
import 'notifications_controller.dart';

enum _Tab { all, needsYou, fromAi }

class NotificationsPanel extends StatefulWidget {
  const NotificationsPanel({super.key, required this.controller, required this.student, required this.onFollow, required this.onSettings});

  final NotificationsController controller;

  /// The calm student side: Doodle, To do, no coral.
  final bool student;

  /// Opens a notification's link (the panel closes).
  final void Function(AppNotification n) onFollow;

  /// Opens the notification settings (the panel closes).
  final VoidCallback onSettings;

  @override
  State<NotificationsPanel> createState() => _NotificationsPanelState();
}

class _NotificationsPanelState extends State<NotificationsPanel> {
  _Tab _tab = _Tab.all;
  bool _help = false;
  bool _quiet = NotificationsController.quiet;

  NotificationsController get _c => widget.controller;

  void _toast(String message, {IconData icon = LucideIcons.check}) => TkToast.show(context, message, icon: icon);

  Future<void> _markAll() async {
    final l = context.t.shell.notifications;
    final ok = await _c.markAllRead();
    if (mounted) ok ? _toast(l.markedAll) : _toast(l.actionFailed, icon: LucideIcons.circleAlert);
  }

  void _toggleQuiet() {
    final l = context.t.shell.notifications;
    final on = NotificationsController.toggleQuiet();
    setState(() => _quiet = on);
    _toast(on ? l.quietOnToast : l.quietOffToast, icon: on ? LucideIcons.moon : LucideIcons.bell);
  }

  Future<void> _open(AppNotification n) async {
    if (!n.read) _c.setRead(n.id, true);
    widget.onFollow(n);
  }

  Future<void> _setRead(AppNotification n, bool read) async {
    final ok = await _c.setRead(n.id, read);
    if (!ok && mounted) _toast(context.t.shell.notifications.actionFailed, icon: LucideIcons.circleAlert);
  }

  Future<void> _remove(AppNotification n) async {
    final l = context.t.shell.notifications;
    final ok = await _c.remove(n.id);
    if (mounted) ok ? _toast(l.removed) : _toast(l.actionFailed, icon: LucideIcons.circleAlert);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return ListenableBuilder(
      listenable: _c,
      builder: (context, _) => Material(
        type: MaterialType.transparency,
        child: Container(
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: tk.rule),
            boxShadow: const [
              BoxShadow(color: Color(0x331D2033), blurRadius: 70, offset: Offset(0, 30)),
              BoxShadow(color: Color(0x0F1D2033), blurRadius: 6, offset: Offset(0, 2)),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 260)),
            switchInCurve: TkMotion.easeOut,
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(begin: Offset(child.key == const ValueKey('help') ? .04 : -.04, 0), end: Offset.zero).animate(a),
                child: child,
              ),
            ),
            child: _help ? KeyedSubtree(key: const ValueKey('help'), child: _helpView(context)) : KeyedSubtree(key: const ValueKey('main'), child: _mainView(context)),
          ),
        ),
      ),
    );
  }

  // ---- the list ----

  Widget _mainView(BuildContext context) {
    final tk = context.tk;
    final l = context.t.shell.notifications;
    final student = widget.student;
    final looks = {for (final n in _c.items) n.id: noteLook(n.kind, student: student)};
    final needs = _c.items.where((n) => looks[n.id]!.needsYou && !n.read).length;
    final shown = switch (_tab) {
      _Tab.all => _c.items,
      _Tab.needsYou => _c.items.where((n) => looks[n.id]!.needsYou).toList(),
      _Tab.fromAi => _c.items.where((n) => looks[n.id]!.fromAi).toList(),
    };

    final header = Padding(
      padding: const EdgeInsets.fromLTRB(18, 18, 12, 10),
      child: Row(
        children: [
          // The title keeps its full width; Mark all read sits at the right, and drops
          // under the title only when a long translation leaves no room beside it.
          Expanded(
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 10,
              runSpacing: 4,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        l.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TkType.display(fontSize: 22, color: tk.ink).copyWith(height: 1),
                      ),
                    ),
                    if (_c.unread > 0) ...[
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: tk.ink, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
                        child: Text(
                          l.newCount(n: _c.unread),
                          style: TkType.mono(fontSize: 12, fontWeight: FontWeight.w600, color: tk.paper),
                        ),
                      ),
                    ],
                  ],
                ),
                _TextLink(label: l.markAll, onPressed: _c.unread > 0 ? _markAll : null),
              ],
            ),
          ),
          TkIconButton(icon: LucideIcons.circleQuestionMark, label: l.help, size: 32, onPressed: () => setState(() => _help = true)),
          TkIconButton(icon: LucideIcons.settings2, label: l.settings, size: 32, onPressed: widget.onSettings),
        ],
      ),
    );

    final tabs = Container(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: tk.rule)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _TabChip(label: l.tabs.all, on: _tab == _Tab.all, onTap: () => setState(() => _tab = _Tab.all)),
            _TabChip(label: student ? l.tabs.toDo : l.tabs.needsYou, count: needs, calm: student, on: _tab == _Tab.needsYou, onTap: () => setState(() => _tab = _Tab.needsYou)),
            _TabChip(label: student ? l.tabs.fromDoodle : l.tabs.fromFolio, on: _tab == _Tab.fromAi, onTap: () => setState(() => _tab = _Tab.fromAi)),
          ],
        ),
      ),
    );

    final Widget body;
    if (!_c.loaded && !_c.failed) {
      body = const _Skeleton();
    } else if (_c.failed && _c.items.isEmpty) {
      body = _Empty(
        art: Icon(LucideIcons.cloudOff, size: 40, color: tk.inkMuted),
        title: l.failedTitle,
        body: l.failedBody,
        action: TkButton(label: l.retry, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: _c.load),
      );
    } else if (shown.isEmpty) {
      final all = _tab == _Tab.all;
      body = _Empty(
        art: SvgPicture.asset(
          student
              ? TkMascots.doodle(DoodleMood.proud, evening: Theme.of(context).brightness == Brightness.dark)
              : TkMascots.folio(FolioMood.done, evening: Theme.of(context).brightness == Brightness.dark),
          width: 96,
          height: 96,
        ),
        title: all ? l.emptyTitle : l.emptyTab,
        body: all ? (student ? l.emptyStudent : l.emptyTeacher) : l.emptyTabBody,
      );
    } else {
      final children = <Widget>[];
      NoteDay? day;
      var i = 0;
      for (final n in shown) {
        final d = noteDay(n.createdAt);
        if (d != day) {
          day = d;
          children.add(_GroupHeading(d));
        }
        children.add(
          TkEntrance(
            index: i++ < 8 ? i : 8,
            child: _Item(
              key: ValueKey(n.id),
              n: n,
              look: looks[n.id]!,
              student: student,
              onOpen: () => _open(n),
              onSetRead: (read) => _setRead(n, read),
              onRemove: () => _remove(n),
              onSettings: widget.onSettings,
            ),
          ),
        );
      }
      body = ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(8, 4, 8, 8), children: children);
    }

    final footer = Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tk.rule)),
      ),
      child: Wrap(
        alignment: _c.hasOlder ? WrapAlignment.spaceBetween : WrapAlignment.end,
        runSpacing: 4,
        children: [
          if (_c.hasOlder) _FooterButton(icon: LucideIcons.history, label: l.older, busy: _c.loadingOlder, onPressed: _c.loadOlder),
          _FooterButton(icon: LucideIcons.moon, label: _quiet ? l.quietOn : l.quiet, onPressed: _toggleQuiet),
        ],
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        tabs,
        Flexible(child: body),
        footer,
      ],
    );
  }

  // ---- What these mean ----

  Widget _helpView(BuildContext context) {
    final tk = context.tk;
    final h = context.t.shell.notificationsHelp;
    final student = widget.student;
    Widget rule(NotificationKind kind, String title, String body) {
      final look = noteLook(kind, student: student);
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: tk.rule)),
        ),
        child: Row(
          children: [
            _KindIcon(look: look, student: student, size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '$title\n',
                      style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                    TextSpan(text: body),
                  ],
                ),
                style: TkType.sans(fontSize: 13.5, color: tk.ink).copyWith(height: 19 / 13.5),
              ),
            ),
          ],
        ),
      );
    }

    Widget tip(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 16, color: tk.inkMuted),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TkType.sans(fontSize: 13.5, color: tk.ink).copyWith(height: 19 / 13.5),
            ),
          ),
        ],
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(10, 12, 14, 10),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: tk.rule)),
          ),
          child: Row(
            children: [
              TkIconButton(icon: LucideIcons.arrowLeft, label: h.back, size: 32, onPressed: () => setState(() => _help = false)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(context.t.shell.notifications.help, style: TkType.display(fontSize: 20, color: tk.ink).copyWith(height: 1)),
              ),
            ],
          ),
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  student ? h.studentIntro : h.teacherIntro,
                  style: TkType.sans(fontSize: 13.5, color: tk.inkMuted).copyWith(height: 19 / 13.5),
                ),
                const SizedBox(height: 10),
                if (student) ...[
                  rule(NotificationKind.folio, h.doodle, h.doodleBody),
                  rule(NotificationKind.doubt, h.teachers, h.teachersBody),
                  rule(NotificationKind.release, h.goodNews, h.goodNewsBody),
                  rule(NotificationKind.post, h.posts, h.postsBody),
                ] else ...[
                  rule(NotificationKind.folio, h.folio, h.folioBody),
                  rule(NotificationKind.doubt, h.needsYou, h.needsYouBody),
                  rule(NotificationKind.submission, h.workIn, h.workInBody),
                  rule(NotificationKind.reminder, h.schedule, h.scheduleBody),
                  rule(NotificationKind.post, h.activity, h.activityBody),
                ],
                const SizedBox(height: 14),
                TkOverline(h.tipsTitle),
                const SizedBox(height: 8),
                tip(LucideIcons.mousePointerClick, h.tipOpen),
                tip(LucideIcons.ellipsis, h.tipMenu),
                tip(LucideIcons.moon, h.tipQuiet),
                tip(LucideIcons.settings2, h.tipSettings(place: student ? h.placeStudent : h.placeTeacher)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ---- pieces ----

class _TextLink extends StatelessWidget {
  const _TextLink({required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final on = onPressed != null;
    return TkPressable(
      onTap: onPressed,
      semanticLabel: label,
      builder: (context, s) => AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(color: on && s.hovered ? tk.actionSoft : tk.actionSoft.clear, borderRadius: BorderRadius.circular(8)),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: on ? tk.actionInk : tk.inkMuted),
        ),
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  const _TabChip({required this.label, required this.on, required this.onTap, this.count = 0, this.calm = false});

  final String label;
  final bool on;
  final VoidCallback onTap;
  final int count;
  final bool calm;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: TkPressable(
        onTap: onTap,
        semanticLabel: label,
        builder: (context, s) => AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(color: on ? tk.paperSunk : tk.paperSunk.clear, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TkType.sans(fontSize: 13.5, fontWeight: on ? FontWeight.w600 : FontWeight.w500, color: on || s.hovered ? tk.ink : tk.inkMuted),
              ),
              if (count > 0) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(color: calm ? tk.actionSoft : tk.coralSoft, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
                  child: Text(
                    '$count',
                    style: TkType.mono(fontSize: 11, fontWeight: FontWeight.w600, color: calm ? tk.actionInk : tk.coralInk),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GroupHeading extends StatelessWidget {
  const _GroupHeading(this.day);

  final NoteDay day;

  @override
  Widget build(BuildContext context) {
    final g = context.t.shell.notifications.groups;
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 4),
      child: TkOverline(switch (day) {
        NoteDay.today => g.today,
        NoteDay.yesterday => g.yesterday,
        NoteDay.earlier => g.earlier,
      }),
    );
  }
}

/// The coloured square for a kind; Folio or Doodle show the mascot on their own tint.
class _KindIcon extends StatelessWidget {
  const _KindIcon({required this.look, required this.student, this.size = 44});

  final NoteLook look;
  final bool student;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    if (look.tone == NoteTone.ai) {
      return Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: student ? tk.marigoldSoft : tk.folioSoft, borderRadius: BorderRadius.circular(size * .32)),
        child: SvgPicture.asset(
          student
              ? TkMascots.doodle(DoodleMood.hello, evening: Theme.of(context).brightness == Brightness.dark)
              : TkMascots.folio(FolioMood.ready, evening: Theme.of(context).brightness == Brightness.dark),
          width: size * .86,
          height: size * .86,
        ),
      );
    }
    final (bg, fg) = look.colours(tk);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(size * .32)),
      child: Icon(look.icon, size: size * .45, color: fg),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({
    super.key,
    required this.n,
    required this.look,
    required this.student,
    required this.onOpen,
    required this.onSetRead,
    required this.onRemove,
    required this.onSettings,
  });

  final AppNotification n;
  final NoteLook look;
  final bool student;
  final VoidCallback onOpen;
  final ValueChanged<bool> onSetRead;
  final VoidCallback onRemove;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.shell.notifications;
    final action = noteAction(n, student: student);
    final unread = !n.read;
    final body = n.body.trim();
    return TkPressable(
      onTap: onOpen,
      semanticLabel: n.title,
      builder: (context, s) => AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.fromLTRB(12, 12, 6, 12),
        decoration: BoxDecoration(
          color: unread ? (s.hovered ? tk.actionSoft : Color.lerp(tk.paperRaised, tk.actionSoft, .45)) : (s.hovered ? tk.paperSunk : tk.paperSunk.clear),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _KindIcon(look: look, student: student),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    n.title,
                    style: TkType.sans(fontSize: 14.5, fontWeight: unread ? FontWeight.w600 : FontWeight.w500, color: tk.ink).copyWith(height: 21 / 14.5),
                  ),
                  if (body.isNotEmpty && look.quote) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
                      decoration: BoxDecoration(
                        color: tk.paperRaised,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(4),
                          bottomLeft: Radius.circular(4),
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                        border: Border(left: BorderSide(color: student ? tk.ink : tk.coral, width: 3)),
                      ),
                      child: Text(
                        body,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: TkType.sans(fontSize: 13.5, color: tk.ink).copyWith(height: 19 / 13.5),
                      ),
                    ),
                  ] else if (body.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      body,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 13.5, color: tk.inkMuted).copyWith(height: 19 / 13.5),
                    ),
                  ],
                  const SizedBox(height: 4),
                  Text(tkAgo(n.createdAt), style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
                  if (action != null) ...[
                    const SizedBox(height: 10),
                    TkButton(label: action, variant: unread ? TkButtonVariant.primary : TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: onOpen),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 4),
            Column(
              children: [
                SizedBox(
                  height: 16,
                  child: unread
                      ? Container(
                          width: 9,
                          height: 9,
                          margin: const EdgeInsets.only(top: 6),
                          decoration: BoxDecoration(color: tk.action, shape: BoxShape.circle),
                        )
                      : null,
                ),
                const SizedBox(height: 4),
                TkMenu(
                  width: 230,
                  items: [
                    TkMenuItem(label: unread ? l.markRead : l.markUnread, icon: unread ? LucideIcons.mailOpen : LucideIcons.mail, onTap: () => onSetRead(unread)),
                    TkMenuItem(label: l.remove, icon: LucideIcons.eyeOff, onTap: onRemove),
                    TkMenuItem(label: l.settings, icon: LucideIcons.bellOff, onTap: onSettings),
                  ],
                  builder: (context, open, isOpen) => AnimatedOpacity(
                    duration: const Duration(milliseconds: 150),
                    opacity: s.hovered || isOpen || s.focused ? 1 : .45,
                    child: TkIconButton(icon: LucideIcons.ellipsis, label: l.more, size: 28, active: isOpen, onPressed: open),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterButton extends StatelessWidget {
  const _FooterButton({required this.icon, required this.label, required this.onPressed, this.busy = false});

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: busy ? null : onPressed,
      semanticLabel: label,
      builder: (context, s) => AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(color: s.hovered ? tk.paperSunk : tk.paperSunk.clear, borderRadius: BorderRadius.circular(8)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (busy)
              SizedBox(width: 15, height: 15, child: CircularProgressIndicator(strokeWidth: 2, color: tk.inkMuted))
            else
              Icon(icon, size: 15, color: s.hovered ? tk.ink : tk.inkMuted),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 13.5, fontWeight: FontWeight.w500, color: s.hovered ? tk.ink : tk.inkMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.art, required this.title, required this.body, this.action});

  final Widget art;
  final String title;
  final String body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 30, 26, 26),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          art,
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TkType.display(fontSize: 22, color: tk.ink).copyWith(height: 1.2),
          ),
          const SizedBox(height: 4),
          Text(
            body,
            textAlign: TextAlign.center,
            style: TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 20 / 14),
          ),
          if (action != null) ...[const SizedBox(height: 14), action!],
        ],
      ),
    );
  }
}

/// Grey shapes in the layout of the items, while the list loads.
class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Widget bar(double w, double h) => FractionallySizedBox(
      widthFactor: w,
      child: Container(
        height: h,
        decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(10)),
      ),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 4; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [bar(.9, 14), const SizedBox(height: 8), bar(.6, 14), const SizedBox(height: 10), bar(.3, 10)],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
