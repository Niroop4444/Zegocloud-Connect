import 'package:go_router/go_router.dart';
import 'package:zegocloud_connect/core/routes/routes.dart';
import 'package:zegocloud_connect/features/auth/view/login_view.dart';
import 'package:zegocloud_connect/features/auth/view/sign_up_view.dart';
import 'package:zegocloud_connect/features/home/view/home_view.dart';
import 'package:zegocloud_connect/features/splash/view/splash_view.dart';

final appRoutes = <GoRoute>[
  GoRoute(
    path: '/splash',
    name: AppRoutes.splash,
    builder: (context, state) => const SplashView(),
  ),

  // Login
  GoRoute(
    path: '/login',
    name: AppRoutes.login,
    builder: (context, state) => const LoginView(),
  ),

  // Sign Up
  GoRoute(
    path: '/signUp',
    name: AppRoutes.signUp,
    builder: (context, state) => const SignUpView(),
  ),

  // Home
  GoRoute(
    path: '/home',
    name: AppRoutes.home,
    builder: (context, state) => const HomeView(),
  ),
];