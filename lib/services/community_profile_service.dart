import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/community_profile.dart';

/// Exception thrown when fetching or parsing the community profile fails.
class CommunityProfileException implements Exception {
  const CommunityProfileException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Service that retrieves a generated community profile from `randomuser.me`.
class CommunityProfileService {
  CommunityProfileService({http.Client? client})
      : _client = client ?? http.Client();

  static final Uri endpoint = Uri.parse('https://randomuser.me/api');
  static const Duration requestTimeout = Duration(seconds: 12);

  final http.Client _client;

  /// Fetches and parses a single [CommunityProfile] using `async`/`await`.
  Future<CommunityProfile> fetchRandomProfile() async {
    http.Response response;
    try {
      response = await _client.get(endpoint).timeout(requestTimeout);
    } on TimeoutException {
      throw const CommunityProfileException(
        'Request timed out. Please check your internet connection and retry.',
      );
    } on SocketException {
      throw const CommunityProfileException(
        'Network error: unable to reach randomuser.me. Check your connection.',
      );
    } on http.ClientException catch (error) {
      throw CommunityProfileException(
        'Network request failed: ${error.message}',
      );
    }

    if (response.statusCode != 200) {
      throw CommunityProfileException(
        'Server returned HTTP ${response.statusCode}. Please try again.',
      );
    }

    if (response.body.trim().isEmpty) {
      throw const CommunityProfileException(
        'Received an empty response from the server.',
      );
    }

    try {
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Unexpected JSON root structure.');
      }

      final results = decoded['results'];
      if (results is! List || results.isEmpty) {
        throw const CommunityProfileException(
          'No profile data was returned by the API.',
        );
      }

      final firstUser = results.first;
      if (firstUser is! Map<String, dynamic>) {
        throw const FormatException('Invalid user record format.');
      }

      return CommunityProfile.fromApiUser(firstUser);
    } on CommunityProfileException {
      rethrow;
    } on FormatException catch (error) {
      throw CommunityProfileException(
        'Invalid profile data received: ${error.message}',
      );
    }
  }
}
