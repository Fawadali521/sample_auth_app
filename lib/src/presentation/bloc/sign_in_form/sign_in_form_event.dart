part of 'sign_in_form_bloc.dart';

@freezed
class SignInFormEvent with _$SignInFormEvent {
  const factory SignInFormEvent.initial() = _Initial;

  // Sign In
  const factory SignInFormEvent.signInWithEmail() = _SignInWithEmail;

  // Sign Up
  const factory SignInFormEvent.signUpWithEmail() = _SignUpWithEmail;

  // 🔑 Password Reset
  const factory SignInFormEvent.resetPassword() = _ResetPassword;

  // TextField events
  const factory SignInFormEvent.emailOnChanged(String email) = _EmailOnChanged;
  const factory SignInFormEvent.nameOnChanged(String name) = _NameOnChanged;
  const factory SignInFormEvent.passwordOnChanged(String password) =
      _PasswordOnChanged;
}
