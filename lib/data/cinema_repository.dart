import '../models/movie_showtime.dart';

class CinemaRepository {
  List<CinemaDay> getDays() {
    return const [
      CinemaDay(weekday: "Hoy", day: "04", month: "julio"),
      CinemaDay(weekday: "miércoles", day: "08", month: "julio"),
      CinemaDay(weekday: "jueves", day: "16", month: "julio"),
      CinemaDay(weekday: "miércoles", day: "29", month: "julio"),
      CinemaDay(weekday: "jueves", day: "30", month: "julio"),
      CinemaDay(weekday: "viernes", day: "31", month: "julio"),
      CinemaDay(weekday: "sábado", day: "01", month: "agosto"),
      CinemaDay(weekday: "domingo", day: "02", month: "agosto"),
    ];
  }

  List<MovieShowtime> getMovies() {
    return const [
      MovieShowtime(
        title: "TOY STORY 5 (DOB)",
        tag: "DOB",
        duration: "1 hr 42 min",
        rating: "APT",
        posterUrl: "assets/images/toy_story5.jpg",
        showtimes: [
          "03:15 PM",
          "05:15 PM",
          "07:15 PM",
          "09:15 PM",
          "03:45 PM",
          "05:45 PM",
          "07:45 PM",
          "09:45 PM",
        ],
      ),
      MovieShowtime(
        title: "MINIONS Y MONSTRUOS (DOB) (R)",
        tag: "PREVENTA DOBLADA",
        duration: "1 hr 30 min",
        rating: "APT",
        posterUrl: "assets/images/minions.jpg",
        showtimes: ["03:00 PM", "05:00 PM", "07:00 PM", "08:45 PM", "04:00 PM"],
      ),
    ];
  }
}
