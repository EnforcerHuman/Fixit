import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixit/features/authentication/data/datasources/firebase_google_aauth_services.dart';
import 'package:fixit/features/authentication/data/datasources/firebase_phone_auth_services.dart';
import 'package:fixit/features/authentication/domain/usecase/auth_error_message.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc() : super(SignUpInitial()) {
    GoogleAuth gauth = GoogleAuth();
    PhoneAuthentication auth = PhoneAuthentication();

    on<SendOTPEvent>((event, emit) async {
//
      emit(OtpSendingState());
      try {
        String id = await auth.sendOTP(
          event.phone,
        );
        emit(OTPSentState(id, event.password, id, event.email));
      } catch (e, stack) {
        logAuthError('send OTP', e, stack);
        emit(SignUpErrorState(authErrorMessage(e)));
      }
    });

    on<VerifyOTPEvent>((event, emit) async {
      emit(OtpVerifyingState());
      try {
        UserCredential credential = await auth.verifyOTP(
            event.otp, event.verificationId, event.email, event.password);
        emit(SignUpSuccessState(credential));
      } catch (e, stack) {
        logAuthError('verify OTP', e, stack);
        emit(SignUpErrorState(authErrorMessage(e)));
      }
    });

    on<GoogleVeification>((event, emit) async {
      emit(GoogleSignUpLoading());
      try {
        User? user = await gauth.signUpWithGoogle();
        if (user == null) {
          emit(GoogleSignUpFailed(
              'An account already exists for that Google login. Sign in instead.'));
        } else {
          emit(GoogleSignUpSuccess(user));
        }
      } catch (e, stack) {
        logAuthError('google sign-up', e, stack);
        emit(GoogleSignUpFailed(authErrorMessage(e)));
      }
    });
  }
}
