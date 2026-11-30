import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:campus_companion_connected/main.dart';
import 'package:campus_companion_connected/services/community_profile_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

String _sampleApiResponse({
  String first = 'Maria',
  String last = 'Santos',
  String email = 'maria.santos@example.com',
  String phone = '0917-555-0199',
  String city = 'Indang',
  String country = 'Philippines',
  String username = 'msantos2026',
  String uuid = '11111111-2222-3333-4444-555555555555',
}) {
  return jsonEncode({
    'results': [
      {
        'name': {'title': 'Ms', 'first': first, 'last': last},
        'email': email,
        'phone': phone,
        'location': {'city': city, 'country': country},
        'login': {
          'uuid': uuid,
          'username': username,
          'password': 'SECRET_PASSWORD_123',
          'salt': 'SECRET_SALT_XYZ',
          'md5': 'SECRET_MD5_HASH',
          'sha1': 'SECRET_SHA1_HASH',
          'sha256': 'SECRET_SHA256_HASH',
        },
        'picture': {
          'large': 'https://example.com/avatar.jpg',
          'medium': 'https://example.com/avatar_m.jpg',
          'thumbnail': 'https://example.com/avatar_t.jpg',
        },
      },
    ],
  });
}

void main() {
  testWidgets(
    'Drawer navigates between Home and About; Home pushes Profile and pops back',
    (WidgetTester tester) async {
      final service = CommunityProfileService(
        client: MockClient((_) async => http.Response(_sampleApiResponse(), 200)),
      );

      await tester.pumpWidget(CampusCompanionApp(profileService: service));
      await tester.pumpAndSettle();

      // Open Drawer -> About
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('About'));
      await tester.pumpAndSettle();

      expect(find.text('Connected Campus Hub'), findsOneWidget);

      // Open Drawer -> Home
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();

      expect(find.text('Campus Resources'), findsOneWidget);

      // Push Profile from Home, then pop back
      await tester.tap(find.byTooltip('Student Profile'));
      await tester.pumpAndSettle();

      expect(find.text('Student Profile'), findsOneWidget);
      expect(find.text('202310452'), findsOneWidget);

      await tester.ensureVisible(find.text('Back to Home'));
      await tester.tap(find.text('Back to Home'));
      await tester.pumpAndSettle();

      expect(find.text('Campus Resources'), findsOneWidget);
    },
  );

  testWidgets(
    'Campus Resources list shows 3+ items and passes selected resource data to detail screen',
    (WidgetTester tester) async {
      final service = CommunityProfileService(
        client: MockClient((_) async => http.Response(_sampleApiResponse(), 200)),
      );

      await tester.pumpWidget(CampusCompanionApp(profileService: service));
      await tester.pumpAndSettle();

      expect(find.text('University Main Library'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Office of Student Services'),
        200,
      );
      expect(find.text('Office of Student Services'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('IT & Computer Laboratory'),
        -200,
      );
      expect(find.text('IT & Computer Laboratory'), findsOneWidget);
      await tester.tap(find.text('IT & Computer Laboratory'));
      await tester.pumpAndSettle();

      expect(find.text('Resource Details'), findsOneWidget);
      expect(find.text('RES-102'), findsOneWidget);
      expect(find.text('IT & Computer Laboratory'), findsOneWidget);
      expect(find.text('4.7'), findsOneWidget);
    },
  );

  testWidgets(
    'Community Profile shows loading, loads user, refreshes, opens detail, and omits secrets',
    (WidgetTester tester) async {
      var callCount = 0;
      final completer = Completer<http.Response>();

      final service = CommunityProfileService(
        client: MockClient((_) async {
          callCount++;
          if (callCount == 1) {
            return completer.future;
          }
          return http.Response(
            _sampleApiResponse(first: 'Carlos', last: 'Reyes'),
            200,
          );
        }),
      );

      await tester.pumpWidget(CampusCompanionApp(profileService: service));
      await tester.pump();

      // Loading state
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Loading community profile...'), findsOneWidget);

      completer.complete(http.Response(_sampleApiResponse(), 200));
      await tester.pumpAndSettle();

      expect(find.text('Ms Maria Santos'), findsOneWidget);

      // Refresh fetches another profile
      await tester.tap(find.text('Refresh'));
      await tester.pumpAndSettle();
      expect(find.text('Ms Carlos Reyes'), findsOneWidget);

      // Tap profile card to open detail view
      await tester.tap(find.text('Ms Carlos Reyes'));
      await tester.pumpAndSettle();

      expect(find.text('maria.santos@example.com'), findsOneWidget);
      expect(find.text('0917-555-0199'), findsOneWidget);
      expect(find.text('Indang, Philippines'), findsWidgets);
      expect(find.text('msantos2026'), findsOneWidget);
      expect(find.text('11111111-2222-3333-4444-555555555555'), findsOneWidget);

      // Security: password, salt, and hash must never be displayed
      expect(find.textContaining('SECRET_PASSWORD_123'), findsNothing);
      expect(find.textContaining('SECRET_SALT_XYZ'), findsNothing);
      expect(find.textContaining('SECRET_MD5_HASH'), findsNothing);
      expect(find.textContaining('SECRET_SHA1_HASH'), findsNothing);
      expect(find.textContaining('SECRET_SHA256_HASH'), findsNothing);
    },
  );

  testWidgets(
    'Community Profile handles HTTP error, invalid data, and network error with Retry',
    (WidgetTester tester) async {
      var attempt = 0;
      final service = CommunityProfileService(
        client: MockClient((_) async {
          attempt++;
          if (attempt == 1) {
            return http.Response('Server Error', 500);
          }
          if (attempt == 2) {
            return http.Response('{"results": []}', 200);
          }
          if (attempt == 3) {
            throw const SocketException('No internet');
          }
          return http.Response(_sampleApiResponse(), 200);
        }),
      );

      await tester.pumpWidget(CampusCompanionApp(profileService: service));
      await tester.pumpAndSettle();

      // 1. HTTP 500 error
      expect(find.textContaining('HTTP 500'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      // 2. Empty results
      expect(find.textContaining('No profile data'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      // 3. Network error
      expect(find.textContaining('Network error'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      // 4. Recovered
      expect(find.text('Ms Maria Santos'), findsOneWidget);
    },
  );
}
