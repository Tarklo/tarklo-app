import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../blocs/auth/auth_bloc.dart';
import '../../i18n/app_locale.dart';
import '../../ui/ui.dart';
import 'state/home_copy.dart';
import 'state/home_cubit.dart';
import 'widgets/doubts_block.dart';
import 'widgets/given_back_block.dart';
import 'widgets/home_parts.dart';
import 'widgets/home_hero.dart';
import 'widgets/next_up_block.dart';
import 'widgets/tomorrow_block.dart';
import 'widgets/folio_block.dart';

/// The teacher's Today: an exercise-book hero with the greeting and the day's progress, then a
/// bento of blocks — Next up (cobalt), Folio (marigold), Tomorrow, Doubts from Doodle and Given back.
/// A fresh cubit loads every time the page opens, so returning here shows the latest day.
class TeacherHomePage extends StatelessWidget {
  const TeacherHomePage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(create: (_) => HomeCubit()..load(), child: const TeacherHomeView());
}

/// The page body for whichever [HomeCubit] is above it (tests provide one on a fake API).
class TeacherHomeView extends StatelessWidget {
  const TeacherHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) => switch (state) {
        HomeLoading() => TkLoading(label: context.t.home.page.loading),
        HomeError(:final message) => TkErrorState(message: message, onRetry: () => context.read<HomeCubit>().load()),
        HomeLoaded() => _Today(state: state),
      },
    );
  }
}

class _Today extends StatelessWidget {
  const _Today({required this.state});

  final HomeLoaded state;

  /// HomeToday's own name first; the signed-in account as a fallback.
  String _firstName(BuildContext context) {
    final fromServer = state.today.teacher.firstName.trim();
    if (fromServer.isNotEmpty) return fromServer;
    final auth = context.read<AuthBloc?>()?.state;
    return auth is AuthSignedInAsTeacher ? firstNameOf(auth.user.firstName) : '';
  }

  @override
  Widget build(BuildContext context) {
    final part = dayPartOf(DateTime.now().hour);
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 4),
      child: TkPageFrame(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TkEntrance(
              index: 1,
              child: HomeHero(today: state.today, firstName: _firstName(context), part: part),
            ),
            const SizedBox(height: _Bento.gap),
            LayoutBuilder(
              builder: (context, c) => _Bento(width: c.maxWidth, state: state, part: part),
            ),
          ],
        ),
      ),
    );
  }
}

/// 12 columns with 20px gaps: 7 + 5, then 4 + 4 + 4 on desktop. Two columns for the soft
/// blocks on tablets, one stack on phones. Blocks rise into place 70ms apart.
class _Bento extends StatelessWidget {
  const _Bento({required this.width, required this.state, required this.part});

  final double width;
  final HomeLoaded state;
  final DayPart part;

  static const gap = 20.0;
  static const _rowOne = 332.0;

  double _span(int n) => n * ((width - 11 * gap) / 12) + (n - 1) * gap;

  void _later(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    cubit.hideNextUp();
    TkToast.undo(context, context.t.home.page.later, cubit.showNextUp);
  }

  @override
  Widget build(BuildContext context) {
    var order = 2;
    Widget rise(Widget child) => TkEntrance(index: order++, child: child);

    if (state.isNewTeacher) return rise(FirstClassBlock(width: width));

    final today = state.today;
    final showNext = !state.nextUpHidden;
    final wide = width >= 1000;
    NextUpBlock next(double w) => NextUpBlock(nextUp: today.nextUp, onLater: () => _later(context), width: w);
    FolioBlock folio({required bool fill}) => FolioBlock(question: folioQuestion(part), suggestions: folioSuggestions(today), fill: fill);
    final tomorrow = TomorrowBlock(tomorrow: today.tomorrow);
    final needs = DoubtsBlock(doubts: today.doubts);
    final given = GivenBackBlock(week: today.week, today: today.date);

    Widget row(List<Widget> children, {double minHeight = 0}) => IntrinsicHeight(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight),
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
      ),
    );

    if (wide) {
      final rowOne = showNext
          ? row(minHeight: _rowOne, [SizedBox(width: _span(7), child: rise(next(_span(7)))), const SizedBox(width: gap), SizedBox(width: _span(5), child: rise(folio(fill: true)))])
          : rise(folio(fill: false));
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HomeAnimatedSize(alignment: Alignment.topCenter, child: rowOne),
          const SizedBox(height: gap),
          row([Expanded(child: rise(tomorrow)), const SizedBox(width: gap), Expanded(child: rise(needs)), const SizedBox(width: gap), Expanded(child: rise(given))]),
        ],
      );
    }

    final blocks = <Widget>[
      if (showNext) rise(next(width)),
      rise(folio(fill: false)),
      if (width >= 680) ...[
        row([Expanded(child: rise(tomorrow)), const SizedBox(width: gap), Expanded(child: rise(needs))]),
        rise(given),
      ] else ...[
        rise(tomorrow),
        rise(needs),
        rise(given),
      ],
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < blocks.length; i++) ...[if (i > 0) const SizedBox(height: gap), blocks[i]],
      ],
    );
  }
}
