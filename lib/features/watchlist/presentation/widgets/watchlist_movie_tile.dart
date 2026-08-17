import 'package:flutter/material.dart';
import '../../domain/entities/watchlist_movie_entity.dart';

class WatchlistMovieTile extends StatelessWidget {
  final WatchlistMovieEntity movie;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;

  const WatchlistMovieTile({
    super.key,
    required this.movie,
    this.onTap,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          movie.posterUrl,
          width: 50,
          height: 72,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            width: 50,
            height: 72,
            color: const Color(0xFF1A1A1A),
            child: const Icon(Icons.movie_outlined, color: Colors.white38, size: 20),
          ),
        ),
      ),
      title: Text(
        movie.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Row(
        children: [
          const Icon(Icons.star, color: Colors.amber, size: 14),
          const SizedBox(width: 4),
          Text(movie.rating.toStringAsFixed(1)),
          const SizedBox(width: 10),
          Text('${movie.year}'),
        ],
      ),
      trailing: IconButton(
        icon: const Icon(Icons.bookmark_remove_outlined, color: Colors.redAccent),
        onPressed: onRemove,
      ),
    );
  }
}
