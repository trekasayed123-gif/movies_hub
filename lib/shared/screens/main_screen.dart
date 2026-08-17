import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/category/presentation/screens/category_screen.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/search/presentation/cubit/search_cubit.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../injection_container.dart';
import '../cubit/nav_cubit.dart';
import '../widgets/bottom_nav_bar.dart';

/// Root screen after Hive/DI are ready. Owns the bottom navigation and
/// keeps each tab's state alive via IndexedStack (so scrolling back to
/// Home doesn't refetch movies every time).
///
/// Order must match BottomNavBar.items: Home, Search, Settings, Category.
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NavCubit(),
      child: const _MainScreenBody(),
    );
  }
}

class _MainScreenBody extends StatelessWidget {
  const _MainScreenBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavCubit, NavState>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(
            index: state.index,
            children: [
              BlocProvider(
                create: (_) => sl<HomeCubit>()..fetchMovies(),
                child: const HomeScreen(),
              ),
              BlocProvider(
                create: (_) => sl<SearchCubit>(),
                child: const SearchScreen(),
              ),
              const SettingsScreen(),
              const CategoryScreen(),
            ],
          ),
          bottomNavigationBar: const BottomNavBar(),
        );
      },
    );
  }
}
