import 'dart:async';

import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/authentication/data/datasources/auth_local%20_data_service.dart';
import 'package:fixit/features/authentication/presentation/bloc/User/user_bloc.dart';
import 'package:fixit/features/authentication/presentation/bloc/sign_up_bloc/sign_up_bloc.dart';
import 'package:fixit/features/main_navigation/presentation/screens/main_screen.dart';
import 'package:fixit/theme/app_theme.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Phone OTP.
///
/// The six boxes, the countdown and the resend all feed the same bloc events
/// the screen used before. A resend updates the verification id the screen
/// verifies against, which is the one thing that had to change to make the
/// resend real: the old id stops working the moment a new code is sent.
class OtpScreen extends StatefulWidget {
  final String verificationId;
  final String password;
  final String phone;
  final String email;
  const OtpScreen({
    super.key,
    required this.verificationId,
    required this.password,
    required this.phone,
    required this.email,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController controller = TextEditingController();
  late String _verificationId = widget.verificationId;

  Timer? _timer;
  int _secondsLeft = 30;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    setState(() => _secondsLeft = 30);
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (!mounted) return;
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft -= 1);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  void _resend() {
    context
        .read<SignUpBloc>()
        .add(SendOTPEvent(widget.phone, widget.email, widget.password));
    _startCountdown();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: BlocConsumer<SignUpBloc, SignUpState>(
        listener: (context, state) async {
          if (state is SignUpErrorState) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.error)));
          } else if (state is SignUpSuccessState) {
            context
                .read<UserBloc>()
                .add(UpdateUserId(state.userCredential.user!.uid));
            AuthLocalDataService.setUserKey(state.userCredential.user!.uid);
            context.read<UserBloc>().add(SubmitUserDate());
            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (ctx) => const MainScreen()),
                (route) => false);
          } else if (state is OTPSentState) {
            // A resend came back with a fresh verification id.
            _verificationId = state.verificationId;
          }
        },
        builder: (context, state) {
          final bool verifying = state is OtpVerifyingState;
          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FixitPageHeader(
                    title: 'Verify your number',
                    subtitle:
                        'We sent a 6-digit code to ${widget.phone}.',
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
                        FixitOtpInput(
                          controller: controller,
                          onCompleted: (_) {
                            if (!verifying) {
                              context.read<SignUpBloc>().add(VerifyOTPEvent(
                                  controller.text,
                                  _verificationId,
                                  widget.email,
                                  widget.password));
                            }
                          },
                        ),
                        const SizedBox(height: FixitSpace.space5),
                        FixitButton(
                          'Verify',
                          loading: verifying,
                          onPressed: () {
                            context.read<SignUpBloc>().add(VerifyOTPEvent(
                                controller.text,
                                _verificationId,
                                widget.email,
                                widget.password));
                          },
                        ),
                        const SizedBox(height: FixitSpace.space4),
                        Center(
                          child: _secondsLeft > 0
                              ? Text(
                                  'Resend code in 0:${_secondsLeft.toString().padLeft(2, '0')}',
                                  style: FixitType.bodySecondary.copyWith(
                                    fontSize: 14,
                                    color: FixitColors.textMuted,
                                  ),
                                )
                              : FixitTextLink(
                                  'Resend code',
                                  fontSize: 14,
                                  onPressed: _resend,
                                ),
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
