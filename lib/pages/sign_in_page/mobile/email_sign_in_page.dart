import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../blocs/auth/auth_bloc.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class EmailSignInFormMobile extends StatefulWidget {
  const EmailSignInFormMobile({super.key});

  @override
  State<EmailSignInFormMobile> createState() => _EmailSignInFormMobileState();
}

class _EmailSignInFormMobileState extends State<EmailSignInFormMobile> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isSignUp = false;
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  void _toggleSignUpMode() {
    setState(() {
      _isSignUp = !_isSignUp;
      _formKey.currentState?.reset();
      _emailController.clear();
      _passwordController.clear();
      _nameController.clear();
    });
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_isSignUp) {
        context.read<AuthBloc>().add(
          AttemptEmailSignUp(
            email: _emailController.text.trim(),
            password: _passwordController.text,
            displayName: _nameController.text.trim(),
          ),
        );
      } else {
        context.read<AuthBloc>().add(
          AttemptEmailSignIn(email: _emailController.text.trim(), password: _passwordController.text),
        );
      }
    }
  }

  void _sendPasswordResetEmail() {
    if (_emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email address first'), backgroundColor: Tk.danger),
      );
      return;
    }

    context.read<AuthBloc>().add(SendPasswordResetEmail(email: _emailController.text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is EmailAccountCreationSuccess) {
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Account Created'),
              content: Text('Account created successfully for ${state.email}. Please sign in.'),
              actions: [
                TextButton(
                  onPressed: () {
                    _toggleSignUpMode();
                    context.pop();
                  },
                  child: const Text('login'),
                ),
              ],
            ),
          );
        }

        if (state is AuthSignedInAsTeacher) {
          context.go('/teacher-dashboard');
        }

        if (state is AuthSignedInAsStudent) {
          context.go('/student-dashboard');
        }

        if (state is AuthSignedInAsAnonymous) {
          context.go('/choose-role');
        }

        if (state is AuthFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Tk.danger));
        } else if (state is PasswordResetEmailSent) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Password reset email sent to ${state.email}'), backgroundColor: Tk.mintInk),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Tk.paper,
        body: SafeArea(
          child: Container(
            height: MediaQuery.of(context).size.height,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.white, Tk.cobaltSoft.withValues(alpha: 0.3)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Tk.cobalt.withValues(alpha: 0.1),
                  spreadRadius: 0,
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: Tk.inkMuted.withValues(alpha: 0.05),
                  spreadRadius: 0,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
              border: Border.all(color: Tk.cobalt.withValues(alpha: 0.1), width: 1),
            ),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Container(
                  constraints:  BoxConstraints(minHeight: MediaQuery.of(context).size.height - 100),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [Tk.cobalt, Tk.cobalt]),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(_isSignUp ? LucideIcons.userRoundPlus : LucideIcons.mail, color: Colors.white, size: 32),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            _isSignUp ? 'Create Account' : 'Welcome Back',
                            style: GoogleFonts.bricolageGrotesque(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: Tk.ink,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _isSignUp ? 'Join us today and get started' : 'Sign in to your account',
                            style: GoogleFonts.lexend(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Tk.inkMuted,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // Name field (only shown for sign up)
                      if (_isSignUp) ...[
                        TextFormField(
                          controller: _nameController,
                          style: GoogleFonts.lexend(fontSize: 16),
                          decoration: InputDecoration(
                            labelText: 'Full Name',
                            hintText: 'Enter your full name',
                            labelStyle: GoogleFonts.lexend(),
                            prefixIcon: Container(
                              margin: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: Tk.cobaltSoft, borderRadius: BorderRadius.circular(8)),
                              child: Icon(LucideIcons.userRound, color: Tk.cobalt, size: 24),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Tk.rule),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Tk.rule),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Tk.cobalt, width: 2),
                            ),
                            filled: true,
                            fillColor: Tk.paperSunk,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your full name';
                            }
                            if (value.trim().length < 2) {
                              return 'Name must be at least 2 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                      ],

                      // Email field
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: GoogleFonts.lexend(fontSize: 16),
                        decoration: InputDecoration(
                          labelText: 'Email Address',
                          hintText: 'Enter your email address',
                          labelStyle: GoogleFonts.lexend(),
                          prefixIcon: Container(
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(color: Tk.cobaltSoft, borderRadius: BorderRadius.circular(8)),
                            child: Icon(LucideIcons.mail, color: Tk.cobalt, size: 24),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Tk.rule),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Tk.rule),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Tk.cobalt, width: 2),
                          ),
                          filled: true,
                          fillColor: Tk.paperSunk,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value.trim())) {
                            return 'Please enter a valid email address';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Password field
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        style: GoogleFonts.lexend(fontSize: 16),
                        decoration: InputDecoration(
                          labelText: 'Password',
                          hintText: _isSignUp ? 'Create a strong password' : 'Enter your password',
                          labelStyle: GoogleFonts.lexend(),
                          prefixIcon: Container(
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(color: Tk.cobaltSoft, borderRadius: BorderRadius.circular(8)),
                            child: Icon(LucideIcons.lockKeyhole, color: Tk.cobalt, size: 24),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword ? LucideIcons.eye : LucideIcons.eyeOff,
                              color: Tk.inkMuted,
                              size: 24,
                            ),
                            onPressed: _togglePasswordVisibility,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Tk.rule),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Tk.rule),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Tk.cobalt, width: 2),
                          ),
                          filled: true,
                          fillColor: Tk.paperSunk,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (_isSignUp && value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),

                      // Submit button
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          final isLoading = state is Loading;
                          return Container(
                            width: double.infinity,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: isLoading
                                    ? [Tk.ruleStrong, Tk.inkMuted]
                                    : [Tk.cobalt, Tk.cobalt],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                if (!isLoading)
                                  BoxShadow(
                                    color: Tk.cobalt.withValues(alpha: 0.3),
                                    spreadRadius: 0,
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: isLoading ? null : _submitForm,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                      height: 28,
                                      width: 28,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 3,
                                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                      ),
                                    )
                                  : Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(_isSignUp ? LucideIcons.userRoundPlus : LucideIcons.logIn, color: Colors.white, size: 22),
                                        const SizedBox(width: 10),
                                        Text(
                                          _isSignUp ? 'Create Account' : 'Sign In',
                                          style: GoogleFonts.lexend(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          );
                        },
                      ),

                      // Forgot password link (only for sign in)
                      if (!_isSignUp) ...[
                        const SizedBox(height: 16),
                        Center(
                          child: TextButton(
                            onPressed: _sendPasswordResetEmail,
                            style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
                            child: Text(
                              'Forgot your password?',
                              style: GoogleFonts.lexend(
                                color: Tk.cobalt,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],

                      const SizedBox(height: 20),

                      // Divider with "or" text
                      Row(
                        children: [
                          Expanded(child: Divider(color: Tk.rule)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'or',
                              style: GoogleFonts.lexend(
                                color: Tk.inkMuted,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Expanded(child: Divider(color: Tk.rule)),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Toggle between sign in and sign up
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                        decoration: BoxDecoration(
                          color: Tk.paperSunk,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Tk.rule),
                        ),
                        child: Row(
                          spacing: 2,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _isSignUp ? 'Already have an account? ' : "Don't have an account? ",
                              style: GoogleFonts.lexend(color: Tk.inkMuted, fontSize: 14),
                            ),
                            GestureDetector(
                              onTap: _toggleSignUpMode,
                              child: Text(
                                _isSignUp ? 'Sign In' : 'Sign Up',
                                style: GoogleFonts.lexend(
                                  color: Tk.cobalt,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // OPtion to go back and explore other sign in methods
                      const SizedBox(height: 12),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            context.go('/sign-in');
                          },
                          style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))
                          ),
                          child: Text(
                            'Back to Sign In Options',
                            style: GoogleFonts.lexend(
                              color: Tk.cobalt,
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
