import 'package:material_ui/material_ui.dart';

import '../screens/about_screen.dart';
import '../screens/home_screen.dart';
import '../services/community_profile_service.dart';

/// Navigation drawer providing access to the Home and About screens.
class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.currentRoute,
    this.profileService,
  });

  /// Expected values: `'home'` or `'about'`.
  final String currentRoute;
  final CommunityProfileService? profileService;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: colorScheme.primary,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: colorScheme.onPrimary,
                  child: Icon(
                    Icons.school,
                    color: colorScheme.primary,
                    size: 22,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Campus Companion',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  'Connected Campus Hub • CvSU',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colorScheme.onPrimary.withValues(alpha: 0.9),
                      ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            selected: currentRoute == 'home',
            onTap: () {
              Navigator.pop(context);
              if (currentRoute != 'home') {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomeScreen(profileService: profileService),
                  ),
                );
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            selected: currentRoute == 'about',
            onTap: () {
              Navigator.pop(context);
              if (currentRoute != 'about') {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AboutScreen(profileService: profileService),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
