import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/authentication/domain/usecase/handle_sign_in.dart';
import 'package:fixit/features/authentication/domain/usecase/validation_methods.dart';
import 'package:fixit/features/authentication/presentation/bloc/sign_in/sign_in_bloc.dart';
import 'package:fixit/features/authentication/presentation/screens/forgot_password_screen.dart';
import 'package:fixit/features/authentication/presentation/screens/sign_up_screen.dart';
import 'package:fixit/features/authentication/presentation/widgets/divider_widget.dart';
import 'package:fixit/features/authentication/presentation/widgets/google_button.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

UserCredential? user;

/// Sign in.
///
/// The screen was rebuilt on the design system; the bloc, the events it sends
/// and the route it lands on are untouched.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    final formkey = GlobalKey<FormState>();

    HandleAuthResultUseCase handleAuthResultUseCase =
        HandleAuthResultUseCaseImpl();

    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: BlocConsumer<SignInBloc, SignInState>(
        listener: (context, state) async {
          if (state is SignInSuccess) {
            handleAuthResultUseCase.onSignInSuccess(
              context,
            );
          } else if (state is SignInError) {
            handleAuthResultUseCase.onSignInError(context, state.error);
          } else if (state is GoogleSignInError) {
            handleAuthResultUseCase.onGoogleSignInError(context, state.error);
          } else if (state is GoogleSignInSucess) {
            handleAuthResultUseCase.onGoogleSignInSuccess(context);
          }
        },
        builder: (context, state) {
          final bool signingIn = state is SignInProcessing;
          final bool googleBusy = state is GoogleSignInProcessing;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FixitHero(
                  padding: EdgeInsets.fromLTRB(
                    FixitSpace.gutter,
                    MediaQuery.paddingOf(context).top + FixitSpace.space3,
                    FixitSpace.gutter,
                    FixitSpace.space8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const FixitBrandChip(),
                      const SizedBox(height: FixitSpace.space5),
                      Text(
                        'Welcome back',
                        style: FixitType.displayOnDark.copyWith(fontSize: 32),
                      ),
                      const SizedBox(height: FixitSpace.space2),
                      Text(
                        'Sign in to book and track your services.',
                        style: FixitType.body.copyWith(
                          fontSize: 15,
                          color: FixitColors.onBrandMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    FixitSpace.gutter,
                    FixitSpace.space6,
                    FixitSpace.gutter,
                    FixitSpace.space8,
                  ),
                  child: Form(
                    key: formkey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FixitField(
                          controller: emailController,
                          label: 'Email',
                          hint: 'you@example.com',
                          icon: Icons.mail_outline_rounded,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.email],
                          validator: ValidationMethods.validateEmail,
                        ),
                        const SizedBox(height: FixitSpace.space4),
                        FixitField(
                          controller: passwordController,
                          label: 'Password',
                          hint: 'Your password',
                          icon: Icons.lock_outline_rounded,
                          obscure: true,
                          showVisibilityToggle: true,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.password],
                          validator: ValidationMethods.validatePassword,
                        ),
                        const SizedBox(height: FixitSpace.space1),
                        Align(
                          alignment: Alignment.centerRight,
                          child: FixitTextLink(
                            'Forgot password?',
                            fontSize: 14,
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (ctx) =>
                                    const ForgotPasswordScreen(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: FixitSpace.space4),
                        FixitButton(
                          'Sign in',
                          loading: signingIn,
                          onPressed: () async {
                            if (formkey.currentState!.validate()) {
                              context.read<SignInBloc>().add(SignInUser(
                                  emailController.text,
                                  passwordController.text));
                            }
                          },
                        ),
                        const SizedBox(height: FixitSpace.space6),
                        const DividerWidget(),
                        const SizedBox(height: FixitSpace.space5),
                        GoogleButton(
                          busy: googleBusy,
                          onTap: () {
                            context.read<SignInBloc>().add(SignInWithGoogle());
                          },
                        ),
                        const SizedBox(height: FixitSpace.space6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'New to Fixit? ',
                              style:
                                  FixitType.bodySecondary.copyWith(fontSize: 14),
                            ),
                            FixitTextLink(
                              'Create an account',
                              fontSize: 14,
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (ctx) => SignUpScreen()));
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
