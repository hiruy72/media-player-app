import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_player/features/home/home_screen.dart';
import 'package:sona_player/features/music/music_home_screen.dart';
import 'package:sona_player/features/music/music_now_playing_screen.dart';
import 'package:sona_player/features/search/search_screen.dart';
import 'package:sona_player/features/settings/settings_screen.dart';
import 'package:sona_player/features/shell/app_shell.dart';
import 'package:sona_player/features/splash/splash_screen.dart';
import 'package:sona_player/features/video/video_library_screen.dart';
import 'package:sona_player/features/video/video_player_screen.dart';
import 'package:sona_player/features/folders/folder_browser_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/videos', builder: (context, state) => const VideoLibraryScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/music', builder: (context, state) => const MusicHomeScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/folders', builder: (context, state) => const FolderBrowserScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
          ],
        ),
      ],
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: '/search',
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: '/video/player',
      pageBuilder: (context, state) {
        final path = state.extra as String? ?? '';
        return CustomTransitionPage<void>(
          key: state.pageKey,
          child: VideoPlayerScreen(initialPath: path),
          transitionDuration: const Duration(milliseconds: 320),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
              child: FadeTransition(opacity: animation, child: child),
            );
          },
        );
      },
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: '/music/now',
      pageBuilder: (context, state) {
        return CustomTransitionPage<void>(
          key: state.pageKey,
          child: const MusicNowPlayingScreen(),
          transitionDuration: const Duration(milliseconds: 340),
          transitionsBuilder: (context, animation, _, child) {
            return SlideTransition(
              position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
              child: child,
            );
          },
        );
      },
    ),
  ],
);
