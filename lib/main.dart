import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:movie_explorer_app/features/auth/logic/auth_cubit.dart';
import 'package:movie_explorer_app/features/movies/logic/movie_cubit.dart';
import 'package:movie_explorer_app/features/favorites/logic/favorites_cubit.dart';
import 'package:movie_explorer_app/features/movies/models/movie_model.dart';
import 'package:movie_explorer_app/core/theme/theme_cubit.dart';
import 'package:movie_explorer_app/features/auth/ui/login_screen.dart';
import 'package:movie_explorer_app/features/movies/ui/home_screen.dart';
import 'firebase_options.dart';

void main() async {
  // Lazim de tkoun awel 7aga
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // 1. Firebase (El ashar f el black screen law el config mesh mazbouta)
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // 2. Hive
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(MovieModelAdapter());
    }
    await Hive.openBox<MovieModel>('favorites_box');

    // 3. SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    runApp(MovieExplorerApp(startRoute: token != null ? '/home' : '/'));
  } catch (e) {
    // Law feh error, hy-etbe3 hna f el Debug Console!
    debugPrint("❌ FIREBASE/HIVE ERROR: $e");
    
    // 7ata law feh error, ha-run el app 3shan el shasha el soda temshy
    runApp(const MovieExplorerApp(startRoute: '/'));
  }
}

class MovieExplorerApp extends StatelessWidget {
  final String startRoute;
  const MovieExplorerApp({super.key, required this.startRoute});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => MovieCubit()..getTrendingMovies()),
        BlocProvider(create: (context) => FavoritesCubit()),
        BlocProvider(create: (context) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Movie Explorer',
            themeMode: mode,
            theme: ThemeData(brightness: Brightness.light, useMaterial3: true),
            darkTheme: ThemeData(brightness: Brightness.dark, useMaterial3: true),
            initialRoute: startRoute,
            routes: {
              '/': (context) => const LoginScreen(),
              '/home': (context) => const HomeScreen(),
            },
          );
        },
      ),
    );
  }
}