import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_player/shared/widgets/mini_music_player.dart';
import 'package:sona_player/shared/widgets/sona_bottom_nav.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(child: navigationShell),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const MiniMusicPlayer(),
                SonaBottomNav(navigationShell: navigationShell),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
