import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/presentation/sign_in_screen.dart';
import '../features/auth/presentation/splash_screen.dart';
import '../features/home/presentation/app_shell.dart';
import '../features/auth/presentation/setup_screen.dart';
import '../features/home/presentation/home_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  StatefulShellBranch tab(String path, String title) => StatefulShellBranch(
        routes: [
          GoRoute(
            path: path,
            builder: (_, _) => Scaffold(
              appBar: AppBar(title: Text(title)),
              body: Center(child: Text('$title comes next')),
            ),
          ),
        ],
      );

  return GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/sign-in', builder: (_, _) => const SignInScreen()),
      GoRoute(path: '/setup', builder: (_, _) => const SetupScreen()),
      GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          tab('/rooms', 'Rooms'),
          tab('/chats', 'Chats'),
          tab('/profile', 'Profile'),
        ],
      ),
    ],
  );
});
