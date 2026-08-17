import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/watchlist/presentation/cubit/watchlist_cubit.dart';
import 'features/watchlist/data/datasources/watchlist_local_data_source.dart';
import 'injection_container.dart';
import 'shared/screens/main_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await Hive.initFlutter();
  await Hive.openBox(watchlistBoxName);


  await registerExternalDependencies();
  await configureDependencies();

  runApp(const MoviesHubApp());
}

class MoviesHubApp extends StatelessWidget {
  const MoviesHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [

        BlocProvider(create: (_) => sl<WatchlistCubit>()..fetchWatchlist()),
      ],
      child: MaterialApp(
        title: 'Movies Hub',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF070502),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFC9A84C),
            brightness: Brightness.dark,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF120D07),
            elevation: 0,
          ),
          useMaterial3: true,
        ),

        home: const MainScreen(),
      ),
    );
  }
}

