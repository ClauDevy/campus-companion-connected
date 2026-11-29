/// A campus resource shown on the Home screen.
class CampusResource {
  const CampusResource({
    required this.id,
    required this.title,
    required this.description,
    required this.rating,
  });

  /// Unique identifier (plain data, not a Flutter widget Key).
  final String id;
  final String title;
  final String description;
  final double rating;
}
