import 'package:lingoacademy/injection.dart';
import 'package:lingoacademy/src/common/index.dart';
import 'package:lingoacademy/src/data/datasource/authentication_remote_data_source.dart';
import 'package:lingoacademy/src/presentation/bloc/authenticator_watcher/authenticator_watcher_bloc.dart';
import 'package:lingoacademy/src/services/ai_tts_stt_service.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  final log = CustomLogger(className: 'DashBoardScreen');
  // final authData = locator<AuthenticationRemoteDataSourceImpl>();
  final authRemoteDataSource = locator<AuthenticationRemoteDataSource>();
  final openAIServices = locator<OpenAITTSSTTServices>();

  @override
  Widget build(BuildContext context) {
    // log.w('authRemoteDataSource: ${authRemoteDataSource.userModel?.toJson()}');
    // final theme = Theme.of(context);
    return BlocConsumer<AuthenticatorWatcherBloc, AuthenticatorWatcherState>(
      listener: (context, state) {
        state.maybeMap(
          orElse: () {},
          unauthenticated: (_) {
            GoRouter.of(context).push(AppRoutes.LOGIN_ROUTE_PATH);
          },
        );
      },
      builder: (context, state) => Scaffold(
        body: ListView(
          padding: EdgeInsets.symmetric(
              horizontal: SCREENPADDING18.w, vertical: SPACE15.h),
          children: [
            GestureDetector(
              onTap: () {
                context
                    .read<AuthenticatorWatcherBloc>()
                    .add(const AuthenticatorWatcherEvent.signOut());
              },
              child: Text(
                "Sign Out",
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: Theme.of(context).primaryColor,
                    fontFamily: PoppinsExtraBold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
