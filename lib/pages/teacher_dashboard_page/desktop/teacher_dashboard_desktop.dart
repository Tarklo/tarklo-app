import 'package:auto_size_text/auto_size_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../../../constants/app_constants.dart';
import '../../../blocs/auth/auth_bloc.dart';
import '../mobile/widgets/wide_tile_mobile.dart';
import 'package:tarklo/theme/tarklo_theme.dart';

class TeacherDashboardDesktop extends StatelessWidget {
  const TeacherDashboardDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) {
        context.go('/teacher-dashboard');
      },
      child: ResponsiveScaledBox(
        width: AppConstants.desktopScaleWidth,
        child: Scaffold(
          backgroundColor: Tk.paper,
          // floatingActionButtonLocation: ExpandableFab.location,
          // floatingActionButton: Container(
          //   margin: const EdgeInsets.only(bottom: 20, right: 28),
          //   child: ExpandableFab(
          //     key: _fabKey,
          //     childrenAnimation: ExpandableFabAnimation.none,
          //     type: ExpandableFabType.up,
          //     openButtonBuilder: RotateFloatingActionButtonBuilder(
          //       child: Icon(Icons.dashboard, color: Tk.ink),
          //       fabSize: ExpandableFabSize.regular,
          //       foregroundColor: Tk.cobalt,
          //       backgroundColor: Colors.white,
          //       shape: CircleBorder(),
          //     ),
          //     closeButtonBuilder: DefaultFloatingActionButtonBuilder(
          //       child: const Icon(Icons.close),
          //       fabSize: ExpandableFabSize.small,
          //       foregroundColor: Tk.danger,
          //       backgroundColor: Colors.white,
          //       shape: CircleBorder(),
          //     ),
          //     children: [
          //       FloatingActionButton.extended(
          //         heroTag: null,
          //         label: Row(
          //           children: [
          //             const Icon(Icons.add),
          //             const SizedBox(width: 10),
          //             Text('Add Question', style: GoogleFonts.lexend(fontSize: 18)),
          //           ],
          //         ),
          //         onPressed: () => context.go('/add-question'),
          //       ),
          //       // FloatingActionButton.extended(
          //       //   heroTag: null,
          //       //   label: Row(
          //       //     children: [
          //       //       const Icon(Icons.book_rounded),
          //       //       const SizedBox(width: 10),
          //       //       Text('Create Assignment', style: GoogleFonts.lexend(fontSize: 18)),
          //       //     ],
          //       //   ),
          //       //   onPressed: () {},
          //       // ),
          //       // FloatingActionButton.extended(
          //       //   heroTag: null,
          //       //   label: Row(
          //       //     children: [
          //       //       const Icon(Icons.business_center_rounded),
          //       //       const SizedBox(width: 10),
          //       //       Text('Add Question Bank', style: GoogleFonts.lexend(fontSize: 18)),
          //       //     ],
          //       //   ),
          //       //   onPressed: () {},
          //       // ),
          //     ],
          //   ),
          // ),
          body: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 100, vertical: 50),
              child: Column(
                children: [
                  Row(
                    spacing: 20,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: AutoSizeText(
                          AppConstants.appName,
                          maxLines: 2,
                          minFontSize: 80,
                          style: GoogleFonts.bricolageGrotesque(fontSize: 80),
                        ),
                      ),
                      Spacer(),
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          if (state is AuthSignedInAsTeacher &&
                              state.user.photoUrl != null) {
                            return GestureDetector(
                              onTap: () {
                                context.go('/profile');
                              },
                              child: CircleAvatar(
                                radius: 30,
                                child: ClipOval(
                                  child: Image.network(
                                    state.user.photoUrl ?? '',
                                  ),
                                ),
                              ),
                            );
                          }
                          return SizedBox.shrink();
                        },
                      ),
                      SizedBox(
                        width: 200,
                        height: 60,
                        child: FilledButton.tonal(
                          onPressed: () {
                            context.read<AuthBloc>().add(SignOut());
                          },
                          child: Text(
                            'Logout',
                            style: GoogleFonts.bricolageGrotesque(fontSize: 24),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 100),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                              onTap: () =>
                                  context.go('/teacher-dashboard/agent'),
                              child: Container(
                                width: 700,
                                height: 350,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Tk.ink,
                                    width: 3,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  spacing: 20,
                                  children: [
                                    Hero(
                                      tag: 'agent',
                                      child: Text(
                                        'Lumen Agent',
                                        style: GoogleFonts.bricolageGrotesque(
                                          fontSize: 46,
                                          color: Tk.ink,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(26.0),
                                      child: TextField(
                                        enabled: false,
                                        maxLines: 3,
                                        style: GoogleFonts.lexend(
                                          fontSize: 16,
                                          color: Tk.ink,
                                        ),
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(),
                                          hintText:
                                              'You can use Lumen Agent to generate assignments, grade them and more.',
                                          hintStyle: GoogleFonts.lexend(
                                            fontSize: 16,
                                            color: Tk.ink,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                context.go('/teacher-dashboard/question-banks');
                              },
                              child: WideTile(
                                title: AutoSizeText(
                                  "Question Banks",
                                  style: GoogleFonts.bricolageGrotesque(fontSize: 46),
                                ),
                                subTitle: AutoSizeText(
                                  "Manage your questions banks",
                                  style: GoogleFonts.lexend(fontSize: 16),
                                ),
                                description: AutoSizeText(
                                  "Questions banks serve as a repository for all of your subjects whether organized by class, subjects, difficulties etc.",
                                  style: GoogleFonts.lexend(fontSize: 16),
                                ),
                                backgroundColor: Tk.dangerSoft,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 50),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            // GestureDetector(
                            //   onTap: () => context.go('/teacher-dashboard/questions'),
                            //   child: WideTile(
                            //     title: AutoSizeText("Questions", style: GoogleFonts.bricolageGrotesque(fontSize: 46)),
                            //     subTitle: AutoSizeText(
                            //       "Browse all questions",
                            //       style: GoogleFonts.lexend(fontSize: 16),
                            //     ),
                            //     description: AutoSizeText(
                            //       "A special question entry powered by AI to help you create questions faster.",
                            //       style: GoogleFonts.lexend(fontSize: 16),
                            //     ),
                            //     backgroundColor: Tk.cobaltSoft,
                            //   ),
                            // ),
                            GestureDetector(
                              onTap: () =>
                                  context.go('/teacher-dashboard/rag-agent'),
                              child: WideTile(
                                title: AutoSizeText(
                                  "Knowledge Based Generation",
                                  style: GoogleFonts.bricolageGrotesque(fontSize: 46),
                                ),
                                subTitle: AutoSizeText(
                                  "Generate questions",
                                  style: GoogleFonts.lexend(fontSize: 16),
                                ),
                                description: AutoSizeText(
                                  "Generate questions based on your knowledge base like curriculum, syllabus etc. using AI.",
                                  style: GoogleFonts.lexend(fontSize: 16),
                                ),
                                backgroundColor: Tk.cobaltSoft,
                              ),
                            ),
                            GestureDetector(
                              onTap: () =>
                                  context.go('/teacher-dashboard/classrooms'),
                              child: WideTile(
                                title: AutoSizeText(
                                  "Classrooms",
                                  style: GoogleFonts.bricolageGrotesque(fontSize: 46),
                                ),
                                subTitle: AutoSizeText(
                                  "Manage classrooms",
                                  style: GoogleFonts.lexend(fontSize: 16),
                                ),
                                description: AutoSizeText(
                                  "Manager your classrooms, add students, teachers, and assign subjects to them.",
                                  style: GoogleFonts.lexend(fontSize: 16),
                                ),
                                backgroundColor: Tk.coralSoft,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 50),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                              onTap: () =>
                                  context.go('/teacher-dashboard/assignments'),
                              child: WideTile(
                                title: AutoSizeText(
                                  "Assignments",
                                  style: GoogleFonts.bricolageGrotesque(fontSize: 46),
                                ),
                                subTitle: AutoSizeText(
                                  "Create and export assignments",
                                  style: GoogleFonts.lexend(fontSize: 16),
                                ),
                                description: AutoSizeText(
                                  "Use AI powered assignment creator to create randomized assignments.",
                                  style: GoogleFonts.lexend(fontSize: 16),
                                ),
                                backgroundColor: Tk.mintSoft,
                              ),
                            ),

                            GestureDetector(
                              onTap: () => context.go('/lecture-planning'),
                              child: WideTile(
                                title: AutoSizeText(
                                  "Lecture Planning",
                                  style: GoogleFonts.bricolageGrotesque(fontSize: 46),
                                ),
                                subTitle: AutoSizeText(
                                  "Create lecture plans",
                                  style: GoogleFonts.lexend(fontSize: 16),
                                ),
                                description: AutoSizeText(
                                  "Use AI powered lecture planner to create lecture plans and even presentation for your classes.",
                                  style: GoogleFonts.lexend(fontSize: 16),
                                ),
                                backgroundColor: Tk.cobaltSoft,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 90),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
