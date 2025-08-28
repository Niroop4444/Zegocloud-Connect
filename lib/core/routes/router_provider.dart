import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zegocloud_connect/core/navigation/navigation_service.dart';
import 'package:zegocloud_connect/core/routes/app_routes.dart';
import 'package:zegocloud_connect/core/routes/provider.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authTokenProvider);

  return GoRouter(
    navigatorKey: NavigationService.navigatorKey,
    initialLocation: '/splash',
    routes:appRoutes,
    redirect: (context, state) {
      final isLoggingIn = state.matchedLocation == '/login';

      if (authState.isLoading) return '/splash';
      final token = authState.value;

      if (token != null && isLoggingIn) return '/home';
      if (token == null && !isLoggingIn) return '/login';

      return null;
    },
  );
});