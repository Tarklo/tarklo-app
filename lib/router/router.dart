import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/pages/sign_in_page/choose_role_page.dart';

import '../features/assignments/new_assignment_page.dart';
import '../features/auth/reset_password_page.dart';
import '../features/auth/tarklo_sign_in_page.dart';
import '../features/banks/question_banks_page.dart';
import '../features/classes/classes_page.dart';
import '../features/doubts/teacher_doubts_page.dart';
import '../features/home/teacher_home_page.dart';
import '../features/landing/landing_page.dart';
import '../features/papers/papers_page.dart';
import '../features/reports/reports_page.dart';
import '../features/shell/student_shell.dart';
import '../features/shell/teacher_shell.dart';
import '../features/student/classes/student_classes_page.dart';
import '../features/student/doubts/student_doubts_page.dart';
import '../features/student/homework/student_homework_page.dart';
import '../features/student/doodle/doodle_home_page.dart';
import '../features/student/doodle/doodle_question_page.dart';
import '../features/student/profile/student_profile_page.dart';
import '../features/teacher_profile/teacher_profile_page.dart';
import '../features/student/progress/student_progress_page.dart';
import '../features/student/today/student_today_page.dart';
import '../features/student/work/student_work_page.dart';
import '../features/system/coming_soon_page.dart';
import '../features/system/status_page.dart';
import '../features/folio/folio_page.dart';
import '../features/folio_voice/folio_voice_page.dart';
import '../pages/loading_page/loading.dart';
import '../services/auth_session.dart';

int? _int(String? v) => v == null ? null : int.tryParse(v);

/// Teacher screens fade in quickly; each page runs its own entrance.
Page<void> _fade(GoRouterState state, Widget child, {LocalKey? key}) => CustomTransitionPage<void>(
  key: key ?? state.pageKey,
  child: child,
  transitionDuration: const Duration(milliseconds: 160),
  reverseTransitionDuration: const Duration(milliseconds: 120),
  transitionsBuilder: (context, animation, _, child) => FadeTransition(
    opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
    child: child,
  ),
);

const _signInPageKey = ValueKey<String>('sign-in-page');

const _signedInPrefixes = ['/home', '/classes', '/doubts', '/banks', '/papers', '/folio', '/reports', '/assignments', '/profile', '/student'];

final GoRouter router = GoRouter(
  // An address nothing matches: the not-found page, not a blank screen.
  errorBuilder: (context, state) => const StatusPage(kind: StatusKind.notFound),
  // Teacher and student screens need a session; without one, start from the loading page,
  // which restores the session or sends the person to sign in.
  redirect: (context, state) {
    final path = state.uri.path;
    final needsSession = _signedInPrefixes.any((p) => path == p || path.startsWith('$p/'));
    if (needsSession && !AuthSession.instance.hasAccessToken) return '/';
    return null;
  },
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => const MaterialPage(child: LoadingPage()),
    ),
    GoRoute(
      path: '/welcome',
      pageBuilder: (context, state) => const MaterialPage(child: LandingPage()),
    ),
    // Sign in and its steps are siblings sharing one page key, so moving between them updates
    // the one page in place (no second page fading over the first, no new Google button).
    GoRoute(
      path: '/sign-in',
      pageBuilder: (context, state) => _fade(state, const TarkloSignInPage(), key: _signInPageKey),
    ),
    GoRoute(
      path: '/sign-in/:step',
      pageBuilder: (context, state) => _fade(state, TarkloSignInPage(step: state.pathParameters['step']!), key: _signInPageKey),
    ),
    GoRoute(
      path: '/reset-password',
      pageBuilder: (context, state) => _fade(state, ResetPasswordPage(token: state.uri.queryParameters['token'])),
    ),
    GoRoute(
      path: '/choose-role',
      pageBuilder: (context, state) => const MaterialPage(child: ChooseRolePage()),
    ),
    // Full-page states (500, offline, maintenance, 403, expired invite) and planned sections.
    // They don't need a session, so they also work from a link or a redirect.
    GoRoute(
      path: '/status/:kind',
      pageBuilder: (context, state) => _fade(state, StatusPage(kind: StatusKind.fromWire(state.pathParameters['kind']) ?? StatusKind.notFound)),
    ),
    GoRoute(
      path: '/soon/:feature',
      pageBuilder: (context, state) {
        final info = comingSoonFeatures[state.pathParameters['feature']];
        return _fade(state, info == null ? const StatusPage(kind: StatusKind.notFound) : ComingSoonPage(info: info));
      },
    ),
    // Old addresses still in bookmarks and emails.
    GoRoute(path: '/student-dashboard', redirect: (context, state) => '/student'),
    GoRoute(path: '/teacher-dashboard', redirect: (context, state) => '/home'),

    // The teacher's screens, inside the pill dock.
    ShellRoute(
      builder: (context, state, child) => TeacherShell(location: state.uri.path, child: child),
      routes: [
        GoRoute(path: '/home', pageBuilder: (context, state) => _fade(state, const TeacherHomePage())),
        GoRoute(
          path: '/classes',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return _fade(state, ClassesPage(classId: _int(q['class']), tab: q['tab'], assignmentId: _int(q['assignment'])));
          },
        ),
        GoRoute(
          path: '/banks',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return _fade(state, QuestionBanksPage(bankId: _int(q['bank']), focusSearch: q['search'] == '1'));
          },
        ),
        GoRoute(
          path: '/papers',
          pageBuilder: (context, state) => _fade(state, PapersPage(paperId: _int(state.uri.queryParameters['paper']))),
        ),
        GoRoute(
          path: '/doubts',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return _fade(state, TeacherDoubtsPage(doubtId: _int(q['doubt']), classId: _int(q['class'])));
          },
        ),
        GoRoute(
          path: '/folio',
          pageBuilder: (context, state) => _fade(state, FolioPage(chatId: _int(state.uri.queryParameters['chat']), ask: state.uri.queryParameters['ask'])),
        ),
        GoRoute(
          path: '/folio/voice',
          pageBuilder: (context, state) {
            // ?class=<id>&label=<name> attaches the class (Take by voice, on its Attendance tab).
            final q = state.uri.queryParameters;
            final classId = q['class'], label = q['label'];
            final attach = classId == null || label == null ? const <ContextChip>[] : [ContextChip(kind: ContextChipKind.classroom, id: classId, label: label)];
            return _fade(state, FolioVoicePage(key: ValueKey('voice-$classId'), attach: attach)); // i18n-ignore
          },
        ),
        GoRoute(
          path: '/profile',
          pageBuilder: (context, state) => _fade(state, TeacherProfilePage(section: state.uri.queryParameters['section'])),
        ),
        GoRoute(
          path: '/reports',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return _fade(state, ReportsPage(classId: _int(q['class']), studentId: q['student']));
          },
        ),
        // Setting work is four routed steps: class → questions → settings → review → assigned.
        GoRoute(
          path: '/assignments/new',
          redirect: (context, state) => state.uri.path == '/assignments/new'
              ? Uri(path: '/assignments/new/class', queryParameters: state.uri.queryParameters.isEmpty ? null : state.uri.queryParameters).toString()
              : null,
        ),
        GoRoute(
          path: '/assignments/new/:step',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return NoTransitionPage(
              key: const ValueKey('new-assignment'),
              child: NewAssignmentPage(step: state.pathParameters['step']!, classId: _int(q['class']), paperId: _int(q['paper'])),
            );
          },
        ),
      ],
    ),

    // The student's screens, inside the student dock.
    ShellRoute(
      builder: (context, state, child) => StudentShell(location: state.uri.path, child: child),
      routes: [
        GoRoute(path: '/student', pageBuilder: (context, state) => _fade(state, const StudentTodayPage())),
        GoRoute(
          path: '/student/homework',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return _fade(state, StudentHomeworkPage(assignmentId: _int(q['assignment']), tab: q['tab'], classId: _int(q['class'])));
          },
        ),
        GoRoute(
          path: '/student/classes',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return _fade(state, StudentClassesPage(classId: _int(q['class']), tab: q['tab'], joinCode: q['code']));
          },
        ),
        // One piece of work: the attempt (steps q1…qN, review, done) or, once marked, the result.
        GoRoute(
          path: '/student/assignments/:id',
          pageBuilder: (context, state) {
            final id = _int(state.pathParameters['id']) ?? 0;
            return NoTransitionPage(
              key: ValueKey('student-work-$id'),
              child: StudentWorkPage(assignmentId: id, step: state.uri.queryParameters['step']),
            );
          },
        ),
        GoRoute(
          path: '/student/progress',
          pageBuilder: (context, state) => _fade(state, StudentProgressPage(classId: _int(state.uri.queryParameters['class']))),
        ),
        GoRoute(
          path: '/student/doodle',
          pageBuilder: (context, state) => _fade(state, DoodleHomePage(chatId: _int(state.uri.queryParameters['chat']))),
        ),
        GoRoute(
          path: '/student/doodle/question',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return _fade(state, DoodleQuestionPage(assignmentId: _int(q['assignment']) ?? 0, questionId: _int(q['question']) ?? 0, mode: q['mode'] ?? 'chat'));
          },
        ),
        GoRoute(
          path: '/student/doubts',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return _fade(state, StudentDoubtsPage(doubtId: _int(q['doubt']), tab: q['tab']));
          },
        ),
        GoRoute(
          path: '/student/profile',
          pageBuilder: (context, state) => _fade(state, StudentProfilePage(section: state.uri.queryParameters['section'])),
        ),
      ],
    ),
  ],
);
