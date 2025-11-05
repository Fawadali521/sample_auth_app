import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart' as bloc_concurrency;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/firebase_options.dart';
import 'package:lingoacademy/injection.dart';
import 'package:lingoacademy/src/common/themes.dart';
import 'package:lingoacademy/src/presentation/bloc/authenticator_watcher/authenticator_watcher_bloc.dart';
import 'package:lingoacademy/src/presentation/bloc/sign_in_form/sign_in_form_bloc.dart';
import 'package:lingoacademy/src/presentation/bloc/speaking_dashboard/speaking_dashboard_bloc.dart';
import 'package:lingoacademy/src/presentation/cubit/onboarding/onboarding_cubit.dart';
import 'package:lingoacademy/src/presentation/cubit/theme/theme_cubit.dart';
import 'package:lingoacademy/src/utilities/app_bloc_observer.dart';
import 'package:lingoacademy/src/utilities/go_router_init.dart';
import 'package:lingoacademy/src/utilities/logger.dart';

void main() {
  logger.runLogging(
    () => runZonedGuarded(
      () async {
        // debugPaintSizeEnabled = true;
        WidgetsFlutterBinding.ensureInitialized();
        await Firebase.initializeApp(
            options: DefaultFirebaseOptions.currentPlatform);
        Bloc.transformer = bloc_concurrency.sequential();
        Bloc.observer = const AppBlocObserver();
        setupLocator();
        SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
        runApp(const LingoAcademyApp());
      },
      logger.logZoneError,
    ),
  );
}

class LingoAcademyApp extends StatelessWidget {
  const LingoAcademyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 896),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => locator<AuthenticatorWatcherBloc>()),
          BlocProvider(create: (_) => locator<SignInFormBloc>()),
          BlocProvider(create: (_) => locator<ThemeCubit>()),
          BlocProvider(create: (_) => locator<SpeakingDashboardBloc>()),
          BlocProvider(create: (_) => OnboardingCubit()),
        ],
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Lingo Academy',
          theme: themeLight(context),
          // darkTheme: themeDark(context),
          routerConfig: routerinit,
        ),
      ),
    );
  }
}
