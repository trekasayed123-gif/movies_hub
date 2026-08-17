
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../injection_container.dart';
import '../../../../shared/widgets/app_drawer.dart';
import '../../../details/presentation/cubit/details_cubit.dart';
import '../../../details/presentation/screens/movie_details_screen.dart';
import '../../../watchlist/presentation/cubit/watchlist_cubit.dart';
import '../../../watchlist/presentation/screens/watchlist_screen.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/movie_card.dart';

/// Expects a HomeCubit to already be provided above it in the widget tree
/// (see main.dart), so it can be reused later inside GoRouter without
/// re-wrapping itself in another BlocProvider.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _HomeView();
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.background,
      drawer: const AppDrawer(),
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppColors.screenBackground),
        child: SafeArea(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              return CustomScrollView(
                slivers: [
                  _HeaderBar(
                    onMenuTap: () => Scaffold.of(context).openDrawer(),
                    onBookmarkTap: () {
                      context.read<WatchlistCubit>().fetchWatchlist();
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const WatchlistScreen()),
                      );
                    },
                  ),
                  const SliverToBoxAdapter(child: _HeroTitle()),
                  if (state is HomeLoading || state is HomeInitial)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: CircularProgressIndicator(color: AppColors.cyan),
                      ),
                    )
                  else if (state is HomeError)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _ErrorState(
                        message: state.message,
                        onRetry: () => context.read<HomeCubit>().fetchMovies(),
                      ),
                    )
                  else if (state is HomeLoaded)
                      if (state.movies.isEmpty)
                        const SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Text(
                              'No movies found',
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          ),
                        )
                      else ...[
                        const SliverToBoxAdapter(
                          child: _SectionHeader(title: 'Trending Movies'),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                          sliver: SliverGrid(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.62,
                            ),
                            delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                final movie = state.movies[index];
                                return MovieCard(
                                  movie: movie,
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => BlocProvider(
                                          create: (_) => sl<DetailsCubit>()
                                            ..fetchDetails(movie.id),
                                          child: MovieDetailsScreen(movieId: movie.id),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              childCount: state.movies.length,
                            ),
                          ),
                        ),
                      ]
                    else
                      const SliverToBoxAdapter(child: SizedBox.shrink()),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeaderBar extends StatelessWidget {
  final VoidCallback onMenuTap;
  final VoidCallback onBookmarkTap;

  const _HeaderBar({required this.onMenuTap, required this.onBookmarkTap});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _CircleIconButton(icon: Icons.menu_rounded, onTap: onMenuTap),
            _CircleIconButton(icon: Icons.bookmark_border_rounded, onTap: onBookmarkTap),
          ],
        ),
      ),
    );
  }
}

class _HeroTitle extends StatelessWidget {
  const _HeroTitle();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 24, 20, 20),
      child: Text(
        'What would you\nlike to watch?',
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 26,
          height: 1.25,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.textPrimary, size: 20),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.pink),
            const SizedBox(height: 12),
            Text(
              message,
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
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}