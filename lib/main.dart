import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'services/community_profile_service.dart';

void main() {
  runApp(const CampusCompanionApp());
}

/// Root widget for Campus Companion: Connected Campus Hub.
class CampusCompanionApp extends StatelessWidget {
  const CampusCompanionApp({
    super.key,
    this.profileService,
  });

  final CommunityProfileService? profileService;

  @override
  Widget build(BuildContext context) {
    const cvsuGreen = Color(0xFF1B5E20);

    return MaterialApp(
      title: 'Campus Companion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: cvsuGreen,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: cvsuGreen,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: HomeScreen(profileService: profileService),
    );
  }
}
