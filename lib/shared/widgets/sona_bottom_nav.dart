import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_player/core/theme/app_theme.dart';
import 'package:sona_player/shared/widgets/glass_container.dart';

class SonaBottomNav extends StatelessWidget {
  const SonaBottomNav({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  void _go(int index) {
    navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: GlassContainer(
        borderRadius: 32,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Icons.home_rounded,
              label: 'Home',
              selected: navigationShell.currentIndex == 0,
              onTap: () => _go(0),
            ),
            _NavItem(
              icon: Icons.video_library_rounded,
              label: 'Videos',
              selected: navigationShell.currentIndex == 1,
              onTap: () => _go(1),
            ),
            _NavItem(
              icon: Icons.library_music_rounded,
              label: 'Music',
              selected: navigationShell.currentIndex == 2,
              onTap: () => _go(2),
            ),
            _NavItem(
              icon: Icons.folder_open_rounded,
              label: 'Folders',
              selected: navigationShell.currentIndex == 3,
              onTap: () => _go(3),
            ),
            _NavItem(
              icon: Icons.settings_rounded,
              label: 'More',
              selected: navigationShell.currentIndex == 4,
              onTap: () => _go(4),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: selected ? AppTheme.primaryGradient : null,
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: AppTheme.accentBlue.withValues(alpha: 0.35),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: selected ? Colors.white : Colors.white54, size: 22),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : Colors.white38,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
