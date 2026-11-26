import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:tarklo/pages/lecture_planning/desktop/lecture_planning%20desktop.dart';
import 'package:tarklo/pages/sign_in_page/choose_role_page.dart';

import '../features/assignments/new_assignment_page.dart';
import '../features/auth/reset_password_page.dart';
import '../features/auth/tarklo_sign_in_page.dart';
import '../features/banks/question_banks_page.dart';
import '../features/classes/classes_page.dart';
import '../features/home/teacher_home_page.dart';
import '../features/landing/landing_page.dart';
import '../features/papers/papers_page.dart';
import '../features/reports/reports_page.dart';
import '../features/shell/teacher_shell.dart';
import '../features/zuro/zuro_page.dart';
import '../pages/about/about.dart';
import '../pages/add_question_page/add_question_page.dart';
import '../pages/assignments_page/assignment_detail_page.dart';
import '../pages/assignments_page/assignments_page.dart';
import '../pages/chat_agent_page/chat_agent_page.dart';
import '../pages/classrooms_page/classrooms.dart';
import '../pages/loading_page/loading.dart';
import '../pages/profile_page/profile_page.dart';
import '../pages/question_bank_page/question_bank.dart';
import '../pages/questions_page/questions.dart';
import '../pages/rag_agent_page/rag_agent_page.dart';
import '../pages/pdf_generator_page/pdf_generator_page.dart';
import '../pages/student_dashboard_page/desktop/student_dashboard_desktop.dart';
import '../pages/students_page/students.dart';
import '../pages/student_detail_page/student_detail.dart';
import '../pages/subscription/subscription.dart';
import '../services/auth_session.dart';

int? _int(String? v) => v == null ? null : int.tryParse(v);

/// Teacher screens fade in quickly; each page runs its own entrance.
Page<void> _fade(GoRouterState state, Widget child) => CustomTransitionPage<void>(
  key: state.pageKey,
  child: child,
  transitionDuration: const Duration(milliseconds: 160),
  reverseTransitionDuration: const Duration(milliseconds: 120),
  transitionsBuilder: (context, animation, _, child) => FadeTransition(
    opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
    child: child,
  ),
);

const _teacherPrefixes = ['/home', '/classes', '/banks', '/papers', '/zuro', '/reports', '/assignments'];

final GoRouter router = GoRouter(
  // Teacher screens need a session; without one, start from the loading page, which
  // restores the session or sends the person to sign in.
  redirect: (context, state) {
    final path = state.uri.path;
    final isTeacherScreen = _teacherPrefixes.any((p) => path == p || path.startsWith('$p/'));
    if (isTeacherScreen && !AuthSession.instance.hasAccessToken) return '/';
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
    GoRoute(
      path: '/sign-in',
      pageBuilder: (context, state) => _fade(state, const TarkloSignInPage()),
      routes: [
        GoRoute(
          path: ':step',
          pageBuilder: (context, state) => _fade(state, TarkloSignInPage(step: state.pathParameters['step']!)),
        ),
      ],
    ),
    GoRoute(
      path: '/reset-password',
      pageBuilder: (context, state) => _fade(state, ResetPasswordPage(token: state.uri.queryParameters['token'])),
    ),
    GoRoute(
      path: '/profile',
      pageBuilder: (context, state) => MaterialPage(child: ProfilePage()),
    ),
    GoRoute(
      path: '/choose-role',
      pageBuilder: (context, state) => const MaterialPage(child: ChooseRolePage()),
    ),
    GoRoute(
      path: '/student-dashboard',
      pageBuilder: (context, state) => MaterialPage(child: StudentDashboardDesktop()),
    ),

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
          path: '/zuro',
          pageBuilder: (context, state) => _fade(state, ZuroPage(chatId: _int(state.uri.queryParameters['chat']))),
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

    // Older screens, kept reachable while the new teacher screens replace them.
    GoRoute(
      path: '/teacher-dashboard',
      redirect: (context, state) => state.uri.path == '/teacher-dashboard' ? '/home' : null,
      routes: [
        GoRoute(
          path: '/subscription',
          pageBuilder: (context, state) => MaterialPage(child: SubscriptionPage()),
        ),
        GoRoute(
          path: '/about',
          pageBuilder: (context, state) => MaterialPage(child: AboutPage()),
        ),
        GoRoute(
          path: '/question-banks',
          pageBuilder: (context, state) => MaterialPage(child: QuestionBankPage()),
        ),
        GoRoute(
          path: '/questions',
          pageBuilder: (context, state) {
            final bankId = state.uri.queryParameters['bank'];
            return MaterialPage(child: Questions(bankId: bankId));
          },
        ),
        GoRoute(
          path: '/classrooms',
          pageBuilder: (context, state) => MaterialPage(child: ClassroomsPage()),
          routes: [
            GoRoute(
              path: '/:classroomId/students',
              pageBuilder: (context, state) {
                final classroomId = state.pathParameters['classroomId'];
                return MaterialPage(child: StudentsPage(classroomId: classroomId!));
              },
              routes: [
                GoRoute(
                  path: '/:studentId',
                  pageBuilder: (context, state) {
                    final classroomId = state.pathParameters['classroomId'];
                    final studentId = state.pathParameters['studentId'];
                    return MaterialPage(
                      child: StudentDetailPage(studentId: studentId!, classroomId: classroomId!),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: '/assignments',
          pageBuilder: (context, state) => MaterialPage(child: AssignmentsPage()),
          routes: [
            GoRoute(
              path: '/:assignmentId',
              pageBuilder: (context, state) {
                final assignmentId = state.pathParameters['assignmentId'];
                return MaterialPage(child: AssignmentDetailPage(assignmentId: assignmentId!));
              },
            ),
          ],
        ),
        GoRoute(
          path: '/pdf-generator',
          pageBuilder: (context, state) => MaterialPage(child: PdfGeneratorPage()),
        ),
        GoRoute(
          path: '/agent',
          pageBuilder: (context, state) => MaterialPage(child: ChatAgentPage()),
        ),
        GoRoute(
          path: '/rag-agent',
          pageBuilder: (context, state) => MaterialPage(child: RagAgentPage()),
        ),
      ],
    ),
    GoRoute(
      path: '/lecture-planning',
      pageBuilder: (context, state) => MaterialPage(child: LecturePlanningDesktop()),
    ),
    GoRoute(
      path: '/add-question',
      pageBuilder: (context, state) => MaterialPage(child: AddQuestion()),
    ),
  ],
);
