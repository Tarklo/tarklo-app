import 'package:auto_size_text/auto_size_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../blocs/auth/auth_bloc.dart';
import '../../../constants/app_constants.dart';
import '../desktop/widgets/wide_tile_desktop.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class TeacherDashboardMobile extends StatelessWidget {
  TeacherDashboardMobile({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Tk.mintInk),
              child: Text(
                AppConstants.appName,
                style: GoogleFonts.bricolageGrotesque(fontSize: 24, color: Colors.white),
              ),
            ),
            ListTile(
              leading: Icon(LucideIcons.logOut),
              title: Text('Logout', style: GoogleFonts.lexend(fontSize: 16)),
              onTap: () {
                Navigator.pop(context);
                context.read<AuthBloc>().add(SignOut());
              },
            ),
            ListTile(
              leading: Icon(LucideIcons.creditCard),
              title: Text(
                'Subscription',
                style: GoogleFonts.lexend(fontSize: 16),
              ),
              onTap: () {
                Navigator.pop(context);
                context.push('/teacher-dashboard/subscription');
              },
            ),
            ListTile(
              leading: Icon(LucideIcons.info),
              title: Text('About', style: GoogleFonts.lexend(fontSize: 16)),
              onTap: () {
                Navigator.pop(context);
                context.push('/teacher-dashboard/about');
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: Text(
          AppConstants.appName,
          style: GoogleFonts.lexend(fontSize: 20),
        ),
        leading: IconButton(
          icon: const Icon(LucideIcons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),
      // floatingActionButtonLocation: ExpandableFab.location,
      // floatingActionButton: ExpandableFab(
      //   key: _fabKey,
      //   childrenAnimation: ExpandableFabAnimation.none,
      //   type: ExpandableFabType.up,
      //   openButtonBuilder: RotateFloatingActionButtonBuilder(
      //     child: Icon(LucideIcons.layoutDashboard, color: Tk.mintInk),
      //     foregroundColor: Tk.cobalt,
      //     backgroundColor: Colors.white,
      //     shape: const CircleBorder(),
      //   ),
      //   closeButtonBuilder: DefaultFloatingActionButtonBuilder(
      //     child: Icon(LucideIcons.x),
      //     fabSize: ExpandableFabSize.small,
      //     foregroundColor: Tk.danger,
      //     backgroundColor: Colors.white,
      //     shape: CircleBorder(),
      //   ),
      //   children: [
      //     FloatingActionButton.extended(
      //       heroTag: null,
      //       label: const Row(children: [Icon(LucideIcons.plus), SizedBox(width: 10), Text('Add Question')]),
      //       onPressed: () => context.go('/add-question'),
      //     ),
      //     FloatingActionButton.extended(
      //       heroTag: null,
      //       label: const Row(children: [Icon(LucideIcons.bookOpen), SizedBox(width: 10), Text('Create Assignment')]),
      //       onPressed: () {},
      //     ),
      //     FloatingActionButton.extended(
      //       heroTag: null,
      //       label: const Row(
      //         children: [Icon(LucideIcons.briefcase), SizedBox(width: 10), Text('Add Question Bank')],
      //       ),
      //       onPressed: () {},
      //     ),
      //   ],
      // ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          WideTile(
            title: AutoSizeText(
              "Question Banks",
              style: GoogleFonts.bricolageGrotesque(fontSize: 30),
            ),
            subTitle: AutoSizeText(
              "Manage your questions_page banks",
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            description: AutoSizeText(
              "Questions banks serve as a repository for all of your subjects whether organized by class, subjects, difficulties etc.",
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            backgroundColor: Tk.dangerSoft,
            onTap: () => context.push('/teacher-dashboard/question-banks'),
          ),
          // const SizedBox(height: 20),
          // WideTile(
          //   title: AutoSizeText("Questions", style: GoogleFonts.bricolageGrotesque(fontSize: 30)),
          //   subTitle: AutoSizeText("Add a new question", style: GoogleFonts.lexend(fontSize: 14)),
          //   description: AutoSizeText(
          //     "A special question entry powered by AI to help you create questions_page faster.",
          //     style: GoogleFonts.lexend(fontSize: 14),
          //   ),
          //   backgroundColor: Tk.cobaltSoft,
          //   onTap: () => context.push('/teacher-dashboard/questions'),
          // ),
          const SizedBox(height: 20),
          WideTile(
            title: AutoSizeText(
              "Chat Agent",
              style: GoogleFonts.bricolageGrotesque(fontSize: 30),
            ),
            subTitle: AutoSizeText(
              "AI-powered teaching assistant",
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            description: AutoSizeText(
              "Interact with an intelligent AI agent to get help with teaching, grading, and educational content creation.",
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            backgroundColor: Tk.mintSoft,
            onTap: () => context.push('/teacher-dashboard/agent'),
          ),
          const SizedBox(height: 20),
          WideTile(
            title: AutoSizeText(
              "RAG Agent",
              style: GoogleFonts.bricolageGrotesque(fontSize: 30),
            ),
            subTitle: AutoSizeText(
              "Knowledge-based AI assistant",
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            description: AutoSizeText(
              "Upload documents and chat with an AI that can answer questions based on your uploaded content.",
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            backgroundColor: Tk.cobaltSoft,
            onTap: () => context.push('/teacher-dashboard/rag-agent'),
          ),
          const SizedBox(height: 20),
          WideTile(
            title: AutoSizeText(
              "Classrooms",
              style: GoogleFonts.bricolageGrotesque(fontSize: 30),
            ),
            subTitle: AutoSizeText(
              "Manage classrooms_page",
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            description: AutoSizeText(
              "Manage your classrooms_page, add students, teachers, and assign subjects to them.",
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            backgroundColor: Tk.coralSoft,
            onTap: () => context.push('/teacher-dashboard/classrooms'),
          ),
          const SizedBox(height: 20),
          WideTile(
            title: AutoSizeText(
              "Assignments",
              style: GoogleFonts.bricolageGrotesque(fontSize: 30),
            ),
            subTitle: AutoSizeText(
              "Create and export assignments_page",
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            description: AutoSizeText(
              "Use AI powered assignment creator to create randomized assignments_page.",
              style: GoogleFonts.lexend(fontSize: 14),
            ),
            backgroundColor: Tk.mintSoft,
            onTap: () => context.push('/teacher-dashboard/assignments'),
          ),
          // const SizedBox(height: 20),
          // WideTile(
          //   title: AutoSizeText("PDF Generator", style: GoogleFonts.bricolageGrotesque(fontSize: 30)),
          //   subTitle: AutoSizeText("Generate question paper PDFs", style: GoogleFonts.lexend(fontSize: 14)),
          //   description: AutoSizeText(
          //     "Create professional question papers in PDF format with various question types and subjects.",
          //     style: GoogleFonts.lexend(fontSize: 14),
          //   ),
          //   backgroundColor: Tk.cobaltSoft,
          //   onTap: () => context.push('/teacher-dashboard/pdf-generator'),
          // ),
        ],
      ),
    );
  }
}
