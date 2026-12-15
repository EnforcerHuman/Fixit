import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/authentication/domain/usecase/handle_sign_up.dart';
import 'package:fixit/features/authentication/domain/usecase/handle_sign_up_result.dart';
import 'package:fixit/features/authentication/domain/usecase/validation_methods.dart';
import 'package:fixit/features/authentication/presentation/bloc/sign_up_bloc/sign_up_bloc.dart';
import 'package:fixit/features/authentication/presentation/screens/sign_in_screen.dart';
import 'package:fixit/features/authentication/presentation/widgets/divider_widget.dart';
import 'package:fixit/features/authentication/presentation/widgets/google_button.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Create account.
///
/// Same bloc, same events, same result handling. The only addition is the
/// consent checkbox the approved design asks for: it gates the submit button,
/// so nothing is sent until it is ticked.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController phonecontroller = TextEditingController();
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final HandleSignUpResultCase handleSignUpResultCase =
      HandleSignUpResultCase();

  bool _agreed = false;

  @override
  void dispose() {
    phonecontroller.dispose();
    namecontroller.dispose();
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  Future<void> _back() async {
    final bool popped = await Navigator.of(context).maybePop();
    if (!popped && mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (ctx) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: BlocConsumer<SignUpBloc, SignUpState>(
        listener: (context, state) {
          if (state is GoogleSignUpSuccess) {
            handleSignUpResultCase.onGoogleSignUpSuccess(context, state.user!);
          } else if (state is GoogleSignUpFailed) {
            handleSignUpResultCase.onGoogleSignUpFailed(
                context, state.errorMessage);
          } else if (state is OTPSentState) {
            handleSignUpResultCase.onOtpSent(context, state.verificationId,
                state.email, state.password, phonecontroller.text);
          }
        },
        builder: (context, state) {
          final bool sending = state is OtpSendingState;
          final bool googleBusy = state is GoogleSignUpLoading;
          return SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: FixitSpace.space2),
                child: Form(
                  key: _formkey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FixitPageHeader(
                        title: 'Create account',
                        subtitle:
                            'One account for bookings, chat and payment receipts.',
                        onBack: _back,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: FixitSpace.gutter,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            FixitField(
                              controller: namecontroller,
                              label: 'Full name',
                              hint: 'Your name',
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your name';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: FixitSpace.space4),
                            FixitField(
                              controller: emailcontroller,
                              label: 'Email',
                              hint: 'you@example.com',
                              keyboardType: TextInputType.emailAddress,
                              autofillHints: const [AutofillHints.email],
                              validator: ValidationMethods.validateEmail,
                            ),
                            const SizedBox(height: FixitSpace.space4),
                            FixitField(
                              controller: phonecontroller,
                              label: 'Phone number',
                              hint: '+91 00000 00000',
                              keyboardType: TextInputType.phone,
                              autofillHints: const [
                                AutofillHints.telephoneNumber
                              ],
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a valid phone number';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: FixitSpace.space4),
                            FixitField(
                              controller: passwordcontroller,
                              label: 'Password',
                              hint: 'At least 8 characters',
                              obscure: true,
                              showVisibilityToggle: true,
                              textInputAction: TextInputAction.done,
                              validator: ValidationMethods.validatePassword,
                            ),
                            const SizedBox(height: FixitSpace.space4),
                            _ConsentRow(
                              agreed: _agreed,
                              onChanged: (bool value) =>
                                  setState(() => _agreed = value),
                            ),
                            const SizedBox(height: FixitSpace.space4),
                            FixitButton(
                              'Create account',
                              loading: sending,
                              onPressed: () {
                                if (!_agreed) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          'Agree to the terms to continue.'),
                                    ),
                                  );
                                  return;
                                }
                                if (_formkey.currentState!.validate()) {
                                  onSignUpButtonPressed(
                                      context,
                                      namecontroller.text,
                                      emailcontroller.text,
                                      phonecontroller.text,
                                      passwordcontroller.text);
                                }
                              },
                            ),
                            const SizedBox(height: FixitSpace.space6),
                            const DividerWidget(),
                            const SizedBox(height: FixitSpace.space5),
                            GoogleButton(
                              busy: googleBusy,
                              onTap: () {
                                context
                                    .read<SignUpBloc>()
                                    .add(GoogleVeification());
                              },
                            ),
                            const SizedBox(height: FixitSpace.space5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Already registered? ',
                                  style: FixitType.bodySecondary
                                      .copyWith(fontSize: 14),
                                ),
                                FixitTextLink(
                                  'Sign in',
                                  fontSize: 14,
                                  onPressed: () {
                                    Navigator.of(context).pushAndRemoveUntil(
                                        MaterialPageRoute(
                                            builder: (ctx) =>
                                                const LoginScreen()),
                                        (route) => false);
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: FixitSpace.space8),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ConsentRow extends StatelessWidget {
  final bool agreed;
  final ValueChanged<bool> onChanged;

  const _ConsentRow({required this.agreed, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!agreed),
      borderRadius: BorderRadius.circular(FixitRadius.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Checkbox(
              value: agreed,
              onChanged: (value) => onChanged(value ?? false),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
          ),
          const SizedBox(width: FixitSpace.space3),
          Expanded(
            // Plain words on purpose: neither page exists in the app yet, and
            // a link that goes nowhere is a fake affordance.
            child: Text(
              'I agree to the Terms of service and Privacy policy.',
              style: FixitType.bodySecondary.copyWith(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
