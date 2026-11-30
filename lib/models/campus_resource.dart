/// Represents a campus facility or service displayed on the Home screen.
class CampusResource {
  const CampusResource({
    required this.id,
    required this.title,
    required this.description,
    required this.rating,
    required this.category,
    required this.location,
    required this.hours,
  });

  /// Unique resource identifier (data field, distinct from Flutter widget Key).
  final String id;
  final String title;
  final String description;
  final double rating;
  final String category;
  final String location;
  final String hours;
}

/// Sample campus resources for Cavite State University - Campus Companion.
const List<CampusResource> sampleCampusResources = [
  CampusResource(
    id: 'RES-101',
    title: 'University Main Library',
    description:
        'Quiet study zones, academic journals, thesis archives, and high-speed Wi-Fi access for research and exam preparation.',
    rating: 4.8,
    category: 'Academic',
    location: 'Ladislao Diwa Hall, Main Campus',
    hours: 'Mon-Sat, 7:30 AM - 6:00 PM',
  ),
  CampusResource(
    id: 'RES-102',
    title: 'IT & Computer Laboratory',
    description:
        'Equipped with modern workstations, Android emulators, and development tools for DCIT programming and software engineering labs.',
    rating: 4.7,
    category: 'Technology',
    location: 'CEIT Building, 2nd Floor',
    hours: 'Mon-Fri, 8:00 AM - 5:00 PM',
  ),
  CampusResource(
    id: 'RES-103',
    title: 'Office of Student Services',
    description:
        'Central hub for student ID validation, scholarship inquiries, organization accreditation, and campus guidance support.',
    rating: 4.6,
    category: 'Support',
    location: 'Student Union Center, Ground Floor',
    hours: 'Mon-Fri, 8:00 AM - 5:00 PM',
  ),
  CampusResource(
    id: 'RES-104',
    title: 'University Health & Wellness Clinic',
    description:
        'Provides first-aid care, annual medical clearance, dental checkups, and wellness consultations for enrolled students.',
    rating: 4.5,
    category: 'Health',
    location: 'Beside University Gymnasium',
    hours: 'Mon-Fri, 8:00 AM - 4:30 PM',
  ),
  CampusResource(
    id: 'RES-105',
    title: 'Campus Innovation & Research Hub',
    description:
        'Collaborative co-working space for capstone teams, group study sessions, and prototype demonstrations.',
    rating: 4.9,
    category: 'Collaboration',
    location: 'Research & Extension Building, Room 302',
    hours: 'Mon-Sat, 8:00 AM - 7:00 PM',
  ),
];
