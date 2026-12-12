class Movie {
  final String id;
  final String title;
  final int year;
  final double rating;
  final String imageUrl;
  final String description;
  final String category;
  bool isWatched;

  Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.rating,
    required this.imageUrl,
    required this.description,
    required this.category,
    this.isWatched = false,
  });
}