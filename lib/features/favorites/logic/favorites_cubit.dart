import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import '../../movies/models/movie_model.dart';

class FavoritesCubit extends Cubit<List<MovieModel>> {
  final Box<MovieModel> _favoriteBox = Hive.box<MovieModel>('favorites_box');

  FavoritesCubit() : super([]) {
    getFavorites(); // Load favorites on start
  }

  void getFavorites() {
    emit(_favoriteBox.values.toList());
  }

  void toggleFavorite(MovieModel movie) {
    if (_favoriteBox.containsKey(movie.id)) {
      _favoriteBox.delete(movie.id);
    } else {
      _favoriteBox.put(movie.id, movie);
    }
    getFavorites(); // Update state
  }

  bool isFavorite(int movieId) {
    return _favoriteBox.containsKey(movieId);
  }
}