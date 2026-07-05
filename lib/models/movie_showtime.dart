class MovieShowtime {
  final String title;
  final String tag; // ej: "DOB", "PREVENTA DOBLADA"
  final String duration;
  final String rating; // ej: "APT"
  final String posterUrl;
  final List<String> showtimes;

  const MovieShowtime({
    required this.title,
    required this.tag,
    required this.duration,
    required this.rating,
    required this.posterUrl,
    required this.showtimes,
  });
}

class CinemaDay {
  final String weekday; // "Hoy", "miércoles", etc.
  final String day; // "04"
  final String month; // "julio"

  const CinemaDay({
    required this.weekday,
    required this.day,
    required this.month,
  });
}
