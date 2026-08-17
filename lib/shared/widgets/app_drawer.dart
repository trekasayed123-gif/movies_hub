
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../features/filter/presentation/screens/filter_screen.dart';
import '../../features/watchlist/presentation/screens/watchlist_screen.dart';

/// Home/Search/Settings/Category now live in the BottomNavBar (see
/// main_screen.dart) — this drawer only holds what ISN'T a bottom tab,
/// so nothing is duplicated between the two.
/// Restyled to match CategoryScreen / WatchlistScreen's AppColors tokens.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppColors.screenBackground),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DrawerHeader(
                child: Row(
                  children: [
                    Icon(Icons.movie_filter, color: AppColors.cyan, size: 32),
                    SizedBox(width: 12),
                    Text(
                      'Movies Hub',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              _DrawerItem(
                icon: Icons.bookmark_border,
                label: 'Watchlist',
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const WatchlistScreen()),
                  );
                },
              ),
              /*
              _DrawerItem(
                icon: Icons.filter_alt_outlined,
                label: 'Filter',
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const FilterScreen()),
                  );
                },
              ),*/
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textSecondary),
      title: Text(label, style: const TextStyle(color: AppColors.textPrimary)),
      onTap: onTap,
    );
  }
}