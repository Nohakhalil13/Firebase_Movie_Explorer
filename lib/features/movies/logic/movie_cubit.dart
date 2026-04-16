import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_explorer_app/features/movies/models/movie_model.dart';

// --- States ---
abstract class MovieState {}
class MovieInitial extends MovieState {}
class MovieLoading extends MovieState {}
class MovieLoaded extends MovieState {
  final List<MovieModel> movies;
  MovieLoaded(this.movies);
}
class MovieError extends MovieState {
  final String message;
  MovieError(this.message);
}

// --- Cubit ---
// ... (ba2y el imports wel states zay ma hya)

class MovieCubit extends Cubit<MovieState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  MovieCubit() : super(MovieInitial());

  // 1. Fetch Trending
  Future<void> getTrendingMovies() async {
    emit(MovieLoading());
    try {
      // 🚨 GHAYARY DE LE 'Movies'
      final snapshot = await _firestore.collection('Movies').get(); 
      final movies = snapshot.docs.map((doc) => MovieModel.fromJson(doc.data())).toList();
      emit(MovieLoaded(movies));
    } catch (e) {
      emit(MovieError("Failed to fetch movies: $e"));
    }
  }

  // 2. Search
  Future<void> searchMovies(String query) async {
    if (query.isEmpty) {
      getTrendingMovies();
      return;
    }

    emit(MovieLoading());
    try {
      // 🚨 GHAYARY DE KAMAN LE 'Movies'
      final snapshot = await _firestore
          .collection('Movies') 
          .where('title', isGreaterThanOrEqualTo: query)
          .where('title', isLessThanOrEqualTo: '$query\uf8ff')
          .get();

      final results = snapshot.docs.map((doc) => MovieModel.fromJson(doc.data())).toList();
      emit(MovieLoaded(results));
    } catch (e) {
      emit(MovieError("Search failed: $e"));
    }
  }
}