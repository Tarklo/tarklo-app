import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../../blocs/auth/auth_bloc.dart';
import '../../../constants/app_constants.dart';
import '../../../cubit/phone_form/phone_number_form_cubit.dart';
import '../components/phone_number_form.dart';
import '../components/sign_in_options.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tarklo/theme/tarklo_theme.dart';

class SignInDesktop extends StatelessWidget {
  const SignInDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaledBox(
      width: AppConstants.desktopScaleWidth,
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSignedInAsTeacher) {
            context.go('/teacher-dashboard');
          }

          if (state is AuthSignedInAsStudent) {
            context.go('/student-dashboard');
          }

          if (state is AuthSignedInAsAnonymous) {
            context.go('/choose-role');
          }
        },
        child: Scaffold(
          backgroundColor: Tk.paper,
          body: Row(
            children: [
              Expanded(
                flex: 1,
                child: Builder(
                  builder: (context) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(TkAssets.lockup, width: 420, semanticsLabel: AppConstants.appName),
                        const SizedBox(height: 24),
                        Text(
                          'Teaching is more than paperwork.',
                          style: GoogleFonts.lexend(fontSize: 18, color: Tk.inkMuted),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    );
                  },
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    const SizedBox(height: 50),
                    Expanded(
                      child: Center(
                        child:
                            BlocBuilder<
                              PhoneNumberFormCubit,
                              PhoneNumberFormState
                            >(
                              builder: (context, state) {
                                return Container(
                                  width: 750,
                                  constraints: const BoxConstraints(
                                    minHeight: 550,
                                    maxHeight: 800,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Tk.inkMuted.withValues(
                                          alpha: 0.5,
                                        ),
                                        spreadRadius: 5,
                                        blurRadius: 7,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child:
                                      (state as PhoneNumberForm)
                                          .isPhoneInputOpen
                                      ? const PhoneNumberFormDesktop()
                                      : const SignInOptionsDesktop(),
                                );
                              },
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
