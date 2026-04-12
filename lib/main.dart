import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

// Importat el Logic (Cubits)
import 'package:movie_explorer_app/features/auth/logic/auth_cubit.dart';
import 'package:movie_explorer_app/features/movies/logic/movie_cubit.dart';
import 'package:movie_explorer_app/features/favorites/logic/favorites_cubit.dart';
import 'package:movie_explorer_app/core/theme/theme_cubit.dart';

// Importat el UI (Screens)
import 'package:movie_explorer_app/features/auth/ui/login_screen.dart';
import 'package:movie_explorer_app/features/movies/ui/home_screen.dart';
import 'package:movie_explorer_app/features/movies/models/movie_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(MovieModelAdapter());
  await Hive.openBox<MovieModel>('favorites_box');

  final prefs = await SharedPreferences.getInstance();
  final String? token = prefs.getString('token');

  runApp(MovieExplorerApp(startRoute: token != null ? '/home' : '/'));
}

class MovieExplorerApp extends StatelessWidget {
  final String startRoute;
  const MovieExplorerApp({super.key, required this.startRoute});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        // Hna bn-call el trending wel popular sawa
        BlocProvider(create: (context) => MovieCubit()..getTrendingMovies()),
        BlocProvider(create: (context) => FavoritesCubit()),
        BlocProvider(create: (context) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, currentMode) {
          return MaterialApp(
            initialRoute: startRoute, // Use the startRoute here
            routes: {
              '/': (context) => LoginScreen(),
              '/home': (context) => const HomeScreen(),
            },
            // ... theme settings ...
          );
        },
      ),
    );
  }
}