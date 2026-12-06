import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/compose/compose_screen.dart';
import '../features/feed/feed_screen.dart';
import '../features/inbox/inbox_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/search/search_screen.dart';
import '../core/theme/vybe_theme.dart';
import 'widgets/main_shell.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainShell(location: state.uri.path, child: child),
      routes: [
        GoRoute(path: '/', builder: (context, state) => const FeedScreen()),
        GoRoute(path: '/search', builder: (context, state) => const SearchScreen()),
        GoRoute(path: '/compose', builder: (context, state) => const ComposeScreen()),
        GoRoute(path: '/inbox', builder: (context, state) => const InboxScreen()),
        GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
      ],
    ),
  ],
);

class VybeApp extends StatelessWidget {
  const VybeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'VYBE',
      debugShowCheckedModeBanner: false,
      theme: VybeTheme.dark,
      routerConfig: _router,
    );
  }
}
