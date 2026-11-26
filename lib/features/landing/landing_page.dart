import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../ui/ui.dart';
import 'landing_content.dart';
import 'state/language_choice.dart';
import 'widgets/ais_section.dart';
import 'widgets/closing_section.dart';
import 'widgets/features_bento.dart';
import 'widgets/hero_section.dart';
import 'widgets/how_section.dart';
import 'widgets/jobs_marquee.dart';
import 'widgets/landing_kit.dart';
import 'widgets/landing_nav.dart';
import 'widgets/students_section.dart';

/// Tarklo's public landing page, shown at /welcome to signed-out visitors on the web.
///
/// It sits outside the teacher shell and draws its own sticky nav. It uses no API: the
/// chats and the Pilo demo are scripted marketing illustrations (see landing_content.dart).
/// Sections: hero with the exercise-book desk, the marquee of jobs, Zuro and Pilo, How it
/// works, What it does, For students, the closing call to action and the footer.
class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final _scroll = ScrollController();
  final _language = LanguageChoice();
  final _sections = {for (final s in LandingSection.values) s: GlobalKey(debugLabel: 'landing-${s.name}')};
  bool _stuck = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  void _onScroll() {
    final stuck = _scroll.hasClients && _scroll.offset > 12;
    if (stuck != _stuck) setState(() => _stuck = stuck);
  }

  void _scrollTo(LandingSection? section) {
    final duration = TkMotion.of(context, const Duration(milliseconds: 650));
    if (section == null) {
      if (!_scroll.hasClients) return;
      duration == Duration.zero ? _scroll.jumpTo(0) : _scroll.animateTo(0, duration: duration, curve: TkMotion.easeOut);
      return;
    }
    final target = _sections[section]!.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(target, duration: duration, curve: TkMotion.easeOut);
  }

  void _signIn() => context.go('/sign-in');

  void _getStarted() => context.go('/sign-in/create-account');

  @override
  void dispose() {
    _scroll.dispose();
    _language.dispose();
    super.dispose();
  }

  Widget _section(LandingSection section, Widget child, double gap) => KeyedSubtree(
    key: _sections[section],
    child: Padding(
      padding: EdgeInsets.only(top: gap),
      child: TkPageFrame(bottom: 0, child: child),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final screen = MediaQuery.sizeOf(context).width;
    final width = landingContentWidth(screen);
    final gap = screen < 720 ? 80.0 : 120.0;

    return LandingScope(
      scroll: _scroll,
      scrollTo: _scrollTo,
      signIn: _signIn,
      getStarted: _getStarted,
      child: Scaffold(
        backgroundColor: tk.paper,
        body: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Positioned.fill(
                child: SingleChildScrollView(
                  controller: _scroll,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: LandingNav.heightFor(screen, stuck: false)),
                      const HeroSection(),
                      const JobsMarquee(),
                      _section(LandingSection.ais, AisSection(width: width), gap),
                      _section(LandingSection.how, HowSection(width: width), gap),
                      _section(LandingSection.features, FeaturesBento(width: width), gap),
                      _section(LandingSection.students, StudentsSection(width: width), gap),
                      Padding(
                        padding: EdgeInsets.only(top: gap),
                        child: TkPageFrame(bottom: 0, child: ClosingCard(width: width)),
                      ),
                      TkPageFrame(bottom: 0, child: LandingFooter(width: width)),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: TkEntrance(
                  offset: -10,
                  child: LandingNav(stuck: _stuck, language: _language),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
