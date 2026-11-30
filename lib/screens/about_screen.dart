import 'package:material_ui/material_ui.dart';

import '../services/community_profile_service.dart';
import '../widgets/app_drawer.dart';

/// About screen reachable from the navigation Drawer.
class AboutScreen extends StatelessWidget {
  const AboutScreen({
    super.key,
    this.profileService,
  });

  final CommunityProfileService? profileService;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
      ),
      drawer: AppDrawer(
        currentRoute: 'about',
        profileService: profileService,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: colorScheme.primaryContainer,
                          child: Icon(
                            Icons.hub_outlined,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Campus Companion',
                                style: textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Connected Campus Hub',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Developed for DCIT 26 (Application Development and Emerging Technologies) at Cavite State University. This app demonstrates Flutter navigation, structured data passing, and asynchronous web API integration.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Card(
              elevation: 1,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.navigation_outlined),
                    title: Text('Navigation (Lab 5)'),
                    subtitle: Text(
                      'Drawer navigation between Home & About, and stack navigation to Profile.',
                    ),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.list_alt_outlined),
                    title: Text('Campus Resources (Lab 6)'),
                    subtitle: Text(
                      'Scrollable campus resource directory passing structured data to details.',
                    ),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.cloud_download_outlined),
                    title: Text('Community API (Lab 7)'),
                    subtitle: Text(
                      'Live profile fetching from randomuser.me with refresh, loading, and error handling.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
