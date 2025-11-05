import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lingoacademy/src/common/enum.dart';
import 'package:lingoacademy/src/domain/usecase/login.dart';
import 'package:lingoacademy/src/domain/usecase/reset_password.dart';
import 'package:lingoacademy/src/domain/usecase/signup.dart';

part 'sign_in_form_bloc.freezed.dart';
part 'sign_in_form_event.dart';
part 'sign_in_form_state.dart';

class SignInFormBloc extends Bloc<SignInFormEvent, SignInFormState> {
  final SignIn _signInWithEmail;
  final SignUp _signUpWithEmail;
  final ResetPassword _resetPassword;

  SignInFormBloc(
      this._signInWithEmail, this._signUpWithEmail, this._resetPassword)
      : super(SignInFormState.initial()) {
    // Register different event handlers for different event types
    on<_Initial>((event, emit) {
      emit(SignInFormState.initial());
    });

    on<_SignInWithEmail>((event, emit) async {
      emit(state.copyWith(state: RequestState.loading));
      final result =
          await _signInWithEmail.execute(state.email, state.password);
      result.fold(
        (f) =>
            emit(state.copyWith(state: RequestState.error, message: f.message)),
        (authStatus) => emit(state.copyWith(
            state: RequestState.loaded,
            message: authStatus?.name ?? "AuthResultStatus.undefined")),
      );
    });

    on<_SignUpWithEmail>((event, emit) async {
      emit(state.copyWith(state: RequestState.loading));
      final result = await _signUpWithEmail.execute(
        state.email,
        state.password,
        state.name,
      );
      log("emit state: ${result.toString()}");
      result.fold(
        (f) =>
            emit(state.copyWith(state: RequestState.error, message: f.message)),
        (authStatus) => emit(state.copyWith(
            state: RequestState.loaded,
            message: authStatus?.name ?? "AuthResultStatus.undefined")),
      );
    });

    on<_ResetPassword>((event, emit) async {
      emit(state.copyWith(state: RequestState.loading));
      final result = await _resetPassword.execute(
        state.email,
      );
      result.fold(
        (f) =>
            emit(state.copyWith(state: RequestState.error, message: f.message)),
        (authStatus) => emit(state.copyWith(
            state: RequestState.loaded,
            message: authStatus?.name ?? "AuthResultStatus.undefined")),
      );
    });

    on<_EmailOnChanged>((event, emit) {
      emit(state.copyWith(email: event.email, state: RequestState.empty));
    });

    on<_NameOnChanged>((event, emit) {
      emit(state.copyWith(
          name: event.name,
          state: RequestState.empty)); // Fixed: using name instead of email
    });

    on<_PasswordOnChanged>((event, emit) {
      emit(state.copyWith(password: event.password, state: RequestState.empty));
    });
  }
}
