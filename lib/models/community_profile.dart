/// Represents a generated community member profile from Random User API.
///
/// Security: Sensitive login fields such as `password`, `salt`, and `hash`
/// (`md5`, `sha1`, `sha256`) are intentionally excluded and never stored.
class CommunityProfile {
  const CommunityProfile({
    required this.fullName,
    required this.imageUrl,
    required this.email,
    required this.phone,
    required this.cityCountry,
    required this.username,
    required this.uuid,
  });

  final String fullName;
  final String imageUrl;
  final String email;
  final String phone;
  final String cityCountry;
  final String username;
  final String uuid;

  /// Parses a single user object from the `results[0]` payload of
  /// `https://randomuser.me/api`.
  factory CommunityProfile.fromApiUser(Map<String, dynamic> user) {
    final name = user['name'];
    final picture = user['picture'];
    final location = user['location'];
    final login = user['login'];

    if (name is! Map<String, dynamic> ||
        picture is! Map<String, dynamic> ||
        location is! Map<String, dynamic> ||
        login is! Map<String, dynamic>) {
      throw const FormatException('Profile payload is missing required sections.');
    }

    final title = (name['title'] ?? '').toString().trim();
    final first = (name['first'] ?? '').toString().trim();
    final last = (name['last'] ?? '').toString().trim();
    final fullName = [title, first, last].where((s) => s.isNotEmpty).join(' ');

    final imageUrl =
        (picture['large'] ?? picture['medium'] ?? picture['thumbnail'] ?? '')
            .toString()
            .trim();
    final email = (user['email'] ?? '').toString().trim();
    final phone = (user['phone'] ?? '').toString().trim();

    final city = (location['city'] ?? '').toString().trim();
    final country = (location['country'] ?? '').toString().trim();
    final cityCountry = [city, country].where((s) => s.isNotEmpty).join(', ');

    final username = (login['username'] ?? '').toString().trim();
    final uuid = (login['uuid'] ?? '').toString().trim();

    if (fullName.isEmpty || imageUrl.isEmpty) {
      throw const FormatException('Profile name or image URL is empty.');
    }

    return CommunityProfile(
      fullName: fullName,
      imageUrl: imageUrl,
      email: email.isEmpty ? 'Not provided' : email,
      phone: phone.isEmpty ? 'Not provided' : phone,
      cityCountry: cityCountry.isEmpty ? 'Not provided' : cityCountry,
      username: username.isEmpty ? 'Not provided' : username,
      uuid: uuid.isEmpty ? 'Not provided' : uuid,
    );
  }
}
