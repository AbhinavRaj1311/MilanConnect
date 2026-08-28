// lib/core/routes/app_router.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/profile/presentation/pages/profile_setup_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../injection_container.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  late final StreamSubscription<dynamic> _subscription;

  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/login',
    refreshListenable: GoRouterRefreshStream(getIt<AuthBloc>().stream),
    redirect: (context, state) {
      final authBloc = getIt<AuthBloc>();
      final isAuthenticated = authBloc.state.isAuthenticated;
      final isProfileComplete = authBloc.state.isProfileComplete;
      final loc = state.matchedLocation;
      final loggingIn = loc == '/login' || loc == '/register';

      if (!isAuthenticated && !loggingIn) return '/login';
      if (isAuthenticated && !isProfileComplete && !loggingIn) return '/profile-setup';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/profile-setup',
        builder: (context, state) => const ProfileSetupPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
}
