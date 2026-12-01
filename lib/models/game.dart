class Game {
  const Game({
    required this.id,
    required this.title,
    required this.genre,
    required this.rating,
    required this.imageUrl,
    required this.description,
    required this.isFeatured,
  });

  final String id;
  final String title;
  final String genre;
  final double rating;
  final String imageUrl;
  final String description;
  final bool isFeatured;
}
