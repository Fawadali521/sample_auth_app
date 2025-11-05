import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lingoacademy/src/common/routes.dart';
import 'package:lingoacademy/src/presentation/page/auth/forgot_screen.dart';
import 'package:lingoacademy/src/presentation/page/auth/sign_in_screen.dart';
import 'package:lingoacademy/src/presentation/page/auth/sign_up_screen.dart';
import 'package:lingoacademy/src/presentation/page/auth/subscription_screen.dart';
import 'package:lingoacademy/src/presentation/page/error/error_screen.dart';
import 'package:lingoacademy/src/presentation/page/onboarding/onboarding_screen.dart';
import 'package:lingoacademy/src/presentation/page/root/root_screen.dart';
import 'package:lingoacademy/src/presentation/page/splash/splash_screen.dart';
import 'package:lingoacademy/src/utilities/logger.dart';

GoRouter routerinit = GoRouter(
  routes: <RouteBase>[
    ///  =================================================================
    ///  ********************** Splash Route *****************************
    /// ==================================================================
    GoRoute(
      name: AppRoutes.SPLASH_ROUTE_NAME,
      path: AppRoutes.SPLASH_ROUTE_PATH,
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),

    ///  =================================================================
    ///  ********************** Onboarding Route *****************************
    /// ==================================================================
    GoRoute(
      name: AppRoutes.ONBOARDING_ROUTE_NAME,
      path: AppRoutes.ONBOARDING_ROUTE_PATH,
      builder: (BuildContext context, GoRouterState state) {
        return OnboardingScreen();
      },
    ),

    ///  =================================================================
    /// ********************** Authentication Routes ********************
    /// ==================================================================
    GoRoute(
      name: AppRoutes.LOGIN_ROUTE_NAME,
      path: AppRoutes.LOGIN_ROUTE_PATH,
      builder: (BuildContext context, GoRouterState state) {
        return const SignInScreen();
      },
    ),
    GoRoute(
      name: AppRoutes.SIGNUP_ROUTE_NAME,
      path: AppRoutes.SIGNUP_ROUTE_PATH,
      builder: (BuildContext context, GoRouterState state) {
        return const SignUpScreen();
      },
    ),
    GoRoute(
      name: AppRoutes.FORGOT_ROUTE_NAME,
      path: AppRoutes.FORGOT_ROUTE_PATH,
      builder: (BuildContext context, GoRouterState state) {
        return const ForgotScreen();
      },
    ),
    GoRoute(
      name: AppRoutes.SUBSCRIPTION_ROUTE_NAME,
      path: AppRoutes.SUBSCRIPTION_ROUTE_PATH,
      builder: (BuildContext context, GoRouterState state) {
        return const SubscriptionScreen();
      },
    ),

    ///  =================================================================
    /// ********************** Root Route ******************************
    /// ==================================================================
    GoRoute(
      name: AppRoutes.ROOT_ROUTE_NAME,
      path: AppRoutes.ROOT_ROUTE_PATH,
      builder: (BuildContext context, GoRouterState state) {
        return const RootScreen();
      },
    ),
  ],
  errorPageBuilder: (context, state) {
    return const MaterialPage(child: ErrorScreen());
  },
  redirect: (context, state) {
    logger.info('redirect: ${state.uri}');
    return null;
  },
);
