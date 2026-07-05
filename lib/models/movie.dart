class Movie {
  final String title;
  final String genre;
  final double rating;
  final String imageUrl;
  final String description;
  final List<String> showtimes;
  final String duration;
  final String tag; // ej: "DOB", "PREVENTA DOBLADA"

  const Movie({
    required this.title,
    required this.genre,
    required this.rating,
    required this.imageUrl,
    required this.description,
    this.showtimes = const [],
    this.duration = "",
    this.tag = "",
  });
}
