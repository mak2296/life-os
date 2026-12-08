import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/journal/journal_screen.dart';
import '../features/mission/mission_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/stats/stats_screen.dart';
import '../features/today/today_screen.dart';
import '../features/vision/vision_screen.dart';
import 'app_shell.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/today',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/today', builder: (_, _) => const TodayScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/vision', builder: (_, _) => const VisionScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/mission', builder: (_, _) => const MissionScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/journal', builder: (_, _) => const JournalScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/stats', builder: (_, _) => const StatsScreen()),
        ]),
      ],
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/settings',
      builder: (_, _) => const SettingsScreen(),
    ),
  ],
);

