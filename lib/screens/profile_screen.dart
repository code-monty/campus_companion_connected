import 'package:material_ui/material_ui.dart';

/// Student Profile screen opened from Home using stack navigation.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: colorScheme.primaryContainer,
              child: Icon(
                Icons.person,
                size: 52,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Juan Dela Cruz',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'BS Computer Science • 3rd Year',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            const Card(
              elevation: 1,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.badge_outlined),
                    title: Text('Student Number'),
                    subtitle: Text('202310452'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.school_outlined),
                    title: Text('Campus'),
                    subtitle: Text('CvSU Don Severino de las Alas Campus'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.computer_outlined),
                    title: Text('College'),
                    subtitle: Text(
                      'College of Engineering and Information Technology',
                    ),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.email_outlined),
                    title: Text('University Email'),
                    subtitle: Text('juan.delacruz@cvsu.edu.ph'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
