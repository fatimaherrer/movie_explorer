import '../models/movie.dart';

class MovieRepository {
  List<Movie> getMovies() {
    return const [
      Movie(
        title: "Super Mario Bros",
        genre: "Animación",
        rating: 4.8,
        imageUrl: "assets/images/mario.jpg",
        description:
            "Mario y Luigi viajan al Reino Champiñón para salvar a la princesa Peach.",
        duration: "1 hr 32 min",
        tag: "DOB",
        showtimes: ["03:15 PM", "05:15 PM", "07:15 PM", "09:15 PM"],
      ),
      Movie(
        title: "Avatar",
        genre: "Ciencia Ficción",
        rating: 4.7,
        imageUrl: "assets/images/avatar.jpg",
        description:
            "Un exmarine viaja al planeta Pandora para una importante misión.",
        duration: "2 hr 42 min",
        tag: "SUB",
        showtimes: ["04:00 PM", "07:00 PM", "10:00 PM"],
      ),
      Movie(
        title: "Batman",
        genre: "Acción",
        rating: 4.6,
        imageUrl: "assets/images/batman.jpg",
        description:
            "Batman investiga una serie de asesinatos cometidos por Enigma.",
        duration: "2 hr 56 min",
        tag: "DOB",
        showtimes: ["03:00 PM", "06:00 PM", "09:00 PM"],
      ),
      Movie(
        title: "Spider-Man",
        genre: "Acción",
        rating: 4.9,
        imageUrl: "assets/images/spiderman.jpg",
        description:
            "Un joven adquiere poderes arácnidos y aprende que un gran poder conlleva una gran responsabilidad.",
        duration: "2 hr 28 min",
        tag: "PREVENTA",
        showtimes: ["03:45 PM", "05:45 PM", "07:45 PM", "09:45 PM"],
      ),
      Movie(
        title: "Inside Out 2",
        genre: "Animación",
        rating: 4.8,
        imageUrl: "assets/images/insideout.jpg",
        description:
            "Riley entra en la adolescencia y nuevas emociones llegan a alterar el equilibrio de su mente.",
        duration: "1 hr 36 min",
        tag: "DOB",
        showtimes: ["03:00 PM", "05:00 PM", "07:00 PM", "08:45 PM"],
      ),
    ];
  }
}
