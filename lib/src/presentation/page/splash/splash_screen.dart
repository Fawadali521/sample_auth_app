import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lingoacademy/injection.dart';
import 'package:lingoacademy/src/common/images.dart';
import 'package:lingoacademy/src/common/routes.dart';
import 'package:lingoacademy/src/presentation/bloc/authenticator_watcher/authenticator_watcher_bloc.dart';
import 'package:lingoacademy/src/services/local_storage_service.dart';
import 'package:lingoacademy/src/utilities/logger_customizations/custom_logger.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final log = CustomLogger(className: 'SplashScreen');
  final localStorage = locator<LocalStorageService>();
  @override
  void initState() {
    init();
    super.initState();
  }

  init() async {
    await localStorage.init();
    Future.delayed(
      const Duration(seconds: 2),
      () {
        Future.microtask(
          // ignore: use_build_context_synchronously
          () => context.read<AuthenticatorWatcherBloc>().add(
                const AuthenticatorWatcherEvent.authCheckRequest(),
              ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthenticatorWatcherBloc, AuthenticatorWatcherState>(
      listener: (context, state) {
        log.e("stateeeeeeeeeeeeeee===========>$state");
        state.maybeMap(
          orElse: () {},
          authenticating: (_) {
            log.e("authenticating");
          },
          authenticated: (_) {
            log.e("authenticated");
            GoRouter.of(context).push(AppRoutes.ROOT_ROUTE_PATH);
          },
          isFirstTime: (_) {
            log.e("isFirstTime");
            GoRouter.of(context).push(AppRoutes.ONBOARDING_ROUTE_PATH);
          },
          unauthenticated: (_) {
            log.e("unauthenticated");
            GoRouter.of(context).push(AppRoutes.LOGIN_ROUTE_PATH);
          },
        );
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor: Theme.of(context).highlightColor,
          statusBarIconBrightness:
              Theme.of(context).brightness == Brightness.light
                  ? Brightness.dark
                  : Brightness.light,
        ),
        child: Scaffold(
          backgroundColor: Theme.of(context).highlightColor,
          body: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 130.w),
              child: Image.asset(
                IconsAssets.LOGOTEXT,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
