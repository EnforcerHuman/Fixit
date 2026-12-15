import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/authentication/presentation/bloc/forgot_password/forgot_password_bloc.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Password reset.
///
/// The approved render asks for a phone number and a code. The app resets by
/// email today and that is the only path wired to Firebase, so the layout is
/// the new one and the field is still email: changing the recovery channel
/// would be a change to the auth flow, which is out of scope here.
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: BlocConsumer<ForgotPasswordBloc, ForgotPasswordState>(
        listener: (context, state) {
          if (state is ResetLinkSent) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Reset link sent to your email id')));
            Navigator.of(context).pop();
          }
        },
        builder: (context, state) {
          final bool sending = state is ResetLinkSending;
          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FixitPageHeader(
                    title: 'Reset password',
                    onBack: () => Navigator.of(context).maybePop(),
                    padding: const EdgeInsets.fromLTRB(
                      FixitSpace.gutter,
                      FixitSpace.space2,
                      FixitSpace.gutter,
                      FixitSpace.space5,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: FixitSpace.gutter,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: FixitIconTile(
                            icon: Icons.lock_outline_rounded,
                            size: 64,
                            background: FixitColors.brandSoft,
                            foreground: FixitColors.brand,
                            radius: FixitRadius.lg,
                          ),
                        ),
                        const SizedBox(height: FixitSpace.space5),
                        Text(
                          'Enter the email on your account and we will send a '
                          'link to set a new password.',
                          style: FixitType.bodySecondary.copyWith(height: 1.5),
                        ),
                        const SizedBox(height: FixitSpace.space5),
                        Form(
                          key: formKey,
                          child: FixitField(
                            controller: emailController,
                            label: 'Email',
                            hint: 'you@example.com',
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.done,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                                return 'Please enter a valid email address';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(height: FixitSpace.space5),
                        FixitButton(
                          'Send reset link',
                          loading: sending,
                          onPressed: () async {
                            if (formKey.currentState!.validate()) {
                              context
                                  .read<ForgotPasswordBloc>()
                                  .add(SentResetLink(emailController.text));
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
