import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../blocs/auth/auth_bloc.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  @override
  void initState() {
    super.initState();
    // Use post-frame callback to avoid calling during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AuthBloc>().add(AuthCheck());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) async {
        if (state is AuthNotSignedIn) {
          // On the web the root of Tarklo is the public landing page; apps go straight to sign in.
          context.go(kIsWeb ? '/welcome' : '/sign-in');
        }

        if (state is AuthSignedInAsTeacher) {
          context.go('/home');
        }

        if (state is AuthSignedInAsStudent) {
          context.go('/student-dashboard');
        }

        if (state is AuthSignedInAsAnonymous) {
          context.go('/choose-role');
        }
      },
      child: const Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}
