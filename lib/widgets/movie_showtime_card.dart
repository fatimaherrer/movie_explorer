import 'package:flutter/material.dart';
import '../models/movie_showtime.dart';

class MovieShowtimeCard extends StatefulWidget {
  final MovieShowtime movie;

  const MovieShowtimeCard({super.key, required this.movie});

  @override
  State<MovieShowtimeCard> createState() => _MovieShowtimeCardState();
}

class _MovieShowtimeCardState extends State<MovieShowtimeCard> {
  int? selectedShowtime;

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;

    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Póster con etiqueta (DOB, PREVENTA, etc.)
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.asset(
                  movie.posterUrl,
                  width: 160,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 8,
                left: -28,
                child: Transform.rotate(
                  angle: -0.78,
                  child: Container(
                    width: 130,
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    color: Colors.red,
                    alignment: Alignment.center,
                    child: Text(
                      movie.tag,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 20),
          // Info + horarios
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "${movie.duration} | ${movie.rating}",
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Horarios",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 14,
                  runSpacing: 14,
                  children: List.generate(movie.showtimes.length, (i) {
                    final isSelected = selectedShowtime == i;
                    return _ShowtimeButton(
                      time: movie.showtimes[i],
                      isSelected: isSelected,
                      onTap: () {
                        setState(() => selectedShowtime = i);
                      },
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShowtimeButton extends StatelessWidget {
  final String time;
  final bool isSelected;
  final VoidCallback onTap;

  const _ShowtimeButton({
    required this.time,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.red : const Color(0xFFDDDDDD),
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          children: [
            Text(
              time,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.black : Colors.grey[700],
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.confirmation_num_outlined,
                  size: 16,
                  color: isSelected ? Colors.red : const Color(0xFFE8A0A0),
                ),
                const SizedBox(width: 4),
                Text(
                  "Comprar",
                  style: TextStyle(
                    color: isSelected ? Colors.red : const Color(0xFFE8A0A0),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
