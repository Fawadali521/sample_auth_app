import 'package:get_it/get_it.dart';
import 'package:lingoacademy/src/data/datasource/authentication_remote_data_source.dart';
import 'package:lingoacademy/src/data/repository/authentication_repository_impl.dart';
import 'package:lingoacademy/src/domain/repositories/autentication_repository.dart';
import 'package:lingoacademy/src/domain/usecase/login.dart';
import 'package:lingoacademy/src/domain/usecase/reset_password.dart';
import 'package:lingoacademy/src/domain/usecase/signup.dart';
import 'package:lingoacademy/src/presentation/bloc/authenticator_watcher/authenticator_watcher_bloc.dart';
import 'package:lingoacademy/src/presentation/bloc/sign_in_form/sign_in_form_bloc.dart';
import 'package:lingoacademy/src/presentation/bloc/speaking_dashboard/speaking_dashboard_bloc.dart';
import 'package:lingoacademy/src/presentation/cubit/theme/theme_cubit.dart';
import 'package:lingoacademy/src/services/ai_tts_stt_service.dart';
import 'package:lingoacademy/src/services/local_storage_service.dart';

final locator = GetIt.instance;

void setupLocator() {
  locator.registerSingleton(LocalStorageService());
  locator.registerSingleton(OpenAITTSSTTServices());
  final authRemoteDataSource = AuthenticationRemoteDataSourceImpl();
  locator.registerLazySingleton<AuthenticationRemoteDataSource>(
    () => authRemoteDataSource,
  );

  // Repositories
  final authRepository = AuthenticationRepositoryImpl(locator());
  locator.registerLazySingleton<AuthenticationRepository>(
    () => authRepository,
  );

  // Use cases
  final signIn = SignIn(locator());
  locator.registerLazySingleton(
    () => signIn,
  );
  final signup = SignUp(locator());
  locator.registerLazySingleton(
    () => signup,
  );
  final resetPassword = ResetPassword(locator());
  locator.registerLazySingleton(
    () => resetPassword,
  );

  final authenticatorWatcherBloc = AuthenticatorWatcherBloc();
  locator.registerLazySingleton(
    () => authenticatorWatcherBloc,
  );

  final signInFormBloc = SignInFormBloc(locator(), locator(), locator());
  locator.registerLazySingleton(
    () => signInFormBloc,
  );

  final themeCubit = ThemeCubit();
  locator.registerLazySingleton(
    () => themeCubit,
  );
  final speakingDashBloc = SpeakingDashboardBloc();
  locator.registerLazySingleton(
    () => speakingDashBloc,
  );
}
