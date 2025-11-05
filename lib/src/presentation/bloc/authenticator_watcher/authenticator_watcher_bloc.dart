import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lingoacademy/injection.dart';
import 'package:lingoacademy/src/data/datasource/authentication_remote_data_source.dart';
import 'package:lingoacademy/src/services/local_storage_service.dart';

import '../../../common/index.dart';

part 'authenticator_watcher_bloc.freezed.dart';
part 'authenticator_watcher_event.dart';
part 'authenticator_watcher_state.dart';

class AuthenticatorWatcherBloc
    extends Bloc<AuthenticatorWatcherEvent, AuthenticatorWatcherState> {
  final log = CustomLogger(className: 'AuthenticatorWatcherBloc');
  final localStorage = locator<LocalStorageService>();
  final authRemoteDataSource = locator<AuthenticationRemoteDataSource>();

  AuthenticatorWatcherBloc()
      : super(const AuthenticatorWatcherState.initial()) {
    on<AuthenticatorWatcherEvent>((event, emit) async {
      await event.map(
        authCheckRequest: (_) async {
          emit(const AuthenticatorWatcherState.authenticating());
          log.e("eeeeeeeeeeee===========>${localStorage.ONBOARDING}");
          if (localStorage.ONBOARDING == '') {
            log.w(
                "eeeeeeeeeeee===========>${localStorage.ONBOARDING} is empty");
            // localStorage.ONBOARDING == 'onboarding'; // no need its will be set in the onboarding last but also if you want not show again set in this place
            emit(const AuthenticatorWatcherState.isFirstTime());
          } else if (FirebaseAuth.instance.currentUser != null) {
            log.e(
                "eeeeeeeeeeee===========>${FirebaseAuth.instance.currentUser}");
            await authRemoteDataSource.getUser();
            if (authRemoteDataSource.userModel != null) {
              emit(const AuthenticatorWatcherState.authenticated());
            } else {
              log.e(
                  "eeeeeeeeeeee===========>${authRemoteDataSource.userModel} is null");
              authRemoteDataSource.userModel = null;
              emit(const AuthenticatorWatcherState.unauthenticated());
            }
          } else {
            log.e(
                "eeeeeeeeeeee===========>${FirebaseAuth.instance.currentUser} is null");
            authRemoteDataSource.userModel = null;
            emit(const AuthenticatorWatcherState.unauthenticated());
          }
        },
        signOut: (_) async {
          emit(const AuthenticatorWatcherState.authenticating());
          localStorage.ACCESS_TOKEN = '';
          FirebaseAuth.instance.signOut();
          emit(const AuthenticatorWatcherState.unauthenticated());
        },
      );
    });
  }
}
