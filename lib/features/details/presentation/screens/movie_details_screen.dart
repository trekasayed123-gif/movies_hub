
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../watchlist/data/models/watchlist_movie_model.dart';
import '../../../watchlist/presentation/cubit/watchlist_cubit.dart';
import '../../domain/entities/movie_detail_entity.dart';
import '../cubit/details_cubit.dart';
import '../cubit/details_state.dart';


class MovieDetailsScreen extends StatelessWidget {
  final int movieId;

  const MovieDetailsScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocBuilder<DetailsCubit, DetailsState>(
        builder: (context, state) {
          if (state is DetailsLoading || state is DetailsInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.cyan),
            );
          }

          if (state is DetailsError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 48, color: AppColors.pink),
                    const SizedBox(height: 12),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.surfaceLight,
                        foregroundColor: AppColors.textPrimary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () =>
                          context.read<DetailsCubit>().fetchDetails(movieId),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is DetailsLoaded) {
            return _DetailsContent(movie: state.movie);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _DetailsContent extends StatelessWidget {
  final MovieDetailEntity movie;

  const _DetailsContent({required this.movie});

  @override
  Widget build(BuildContext context) {
    // rating is out of 10 in the data; show as 5-star scale.
    final starRating = (movie.rating / 2).clamp(0, 5);

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                height: 340,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    movie.backgroundImage.isNotEmpty
                        ? Image.network(
                      movie.backgroundImage,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                      const ColoredBox(color: AppColors.surface),
                    )
                        : (movie.largeCoverImage.isNotEmpty
                        ? Image.network(movie.largeCoverImage, fit: BoxFit.cover)
                        : const ColoredBox(color: AppColors.surface)),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.15),
                            AppColors.background,
                          ],
                          stops: const [0.35, 1.0],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // top bar: back + menu
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _GlassIconButton(
                        icon: Icons.arrow_back_ios_new_rounded,
                        onTap: () => Navigator.of(context).maybePop(),
                      ),
                      Builder(
                        builder: (context) {
                          final watchlistCubit = context.watch<WatchlistCubit>();
                          final saved = watchlistCubit.isInWatchlist(movie.id);
                          return _GlassIconButton(
                            icon: saved ? Icons.bookmark : Icons.bookmark_add_outlined,
                            onTap: () {
                              if (saved) {
                                context.read<WatchlistCubit>().remove(movie.id);
                              } else {
                                context.read<WatchlistCubit>().add(
                                  WatchlistMovieModel.fromMovieDetailEntity(movie),
                                );
                              }
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              // gradient play button, overlapping the bottom of the hero image
              if (movie.youtubeTrailerUrl.isNotEmpty)
                Positioned(
                  right: 24,
                  bottom: -28,
                  child: _GradientPlayButton(
                    onTap: () {
                      // TODO: launch movie.youtubeTrailerUrl with url_launcher
                    },
                  ),
                ),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  movie.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  [
                    '${movie.year}',
                    if (movie.genres.isNotEmpty) movie.genres.join('-'),
                    movie.runtimeFormatted,
                  ].where((s) => s.isNotEmpty).join(' • '),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                ),
                const SizedBox(height: 12),
                _StarRow(rating: starRating.toDouble()),
                const SizedBox(height: 20),
                Text(
                  movie.descriptionFull.isNotEmpty
                      ? movie.descriptionFull
                      : 'No description available.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    height: 1.6,
                    fontSize: 13.5,
                  ),
                ),
                if (movie.genres.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: movie.genres
                          .map(
                            (g) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white.withOpacity(0.08)),
                          ),
                          child: Text(
                            g,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      )
                          .toList(),
                    ),
                  ),
                ],
                const SizedBox(height: 28),
                _WatchlistButton(movie: movie),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StarRow extends StatelessWidget {
  final double rating; // 0..5

  const _StarRow({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final filled = index < rating.round();
        return Icon(
          filled ? Icons.star_rounded : Icons.star_outline_rounded,
          color: AppColors.amber,
          size: 20,
        );
      }),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _GlassIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.35),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.15)),
        ),
        child: Icon(icon, color: AppColors.textPrimary, size: 18),
      ),
    );
  }
}

class _GradientPlayButton extends StatelessWidget {
  final VoidCallback onTap;

  const _GradientPlayButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 64,
        height: 64,
        padding: const EdgeInsets.all(3),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColors.accentRing,
        ),
        child: Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.background,
          ),
          child: const Icon(Icons.play_arrow_rounded, color: AppColors.textPrimary, size: 30),
        ),
      ),
    );
  }
}

class _WatchlistButton extends StatelessWidget {
  final MovieDetailEntity movie;

  const _WatchlistButton({required this.movie});

  @override
  Widget build(BuildContext context) {
    final watchlistCubit = context.watch<WatchlistCubit>();
    final saved = watchlistCubit.isInWatchlist(movie.id);

    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: saved ? null : AppColors.accentLinear,
          color: saved ? AppColors.surface : null,
          border: saved ? Border.all(color: Colors.white.withOpacity(0.1)) : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              if (saved) {
                context.read<WatchlistCubit>().remove(movie.id);
              } else {
                context.read<WatchlistCubit>().add(
                  WatchlistMovieModel.fromMovieDetailEntity(movie),
                );
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    saved ? Icons.bookmark : Icons.bookmark_add_outlined,
                    color: AppColors.textPrimary,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    saved ? 'In Watchlist' : 'Add to Watchlist',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}