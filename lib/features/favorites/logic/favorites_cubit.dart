import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_explorer_app/features/movies/models/movie_model.dart';

// --- States ---
abstract class FavoritesState {}
class FavoritesInitial extends FavoritesState {}
class FavoritesLoading extends FavoritesState {}
class FavoritesLoaded extends FavoritesState {
  final List<MovieModel> favorites;
  FavoritesLoaded(this.favorites);
}
class FavoritesError extends FavoritesState {
  final String message;
  FavoritesError(this.message);
}

// --- Cubit ---
class FavoritesCubit extends Cubit<FavoritesState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  FavoritesCubit() : super(FavoritesInitial());

  CollectionReference<Map<String, dynamic>> get _userFavs {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User not logged in");
    return _firestore.collection('users').doc(user.uid).collection('favorites');
  }

  Future<void> getFavorites() async {
    emit(FavoritesLoading());
    try {
      final snapshot = await _userFavs.get();
      final favs = snapshot.docs.map((doc) => MovieModel.fromJson(doc.data())).toList();
      emit(FavoritesLoaded(favs));
    } catch (e) {
      emit(FavoritesError("Failed to load favorites: $e"));
    }
  }

  Future<void> toggleFavorite(MovieModel movie) async {
    try {
      final doc = _userFavs.doc(movie.id.toString());
      final docSnapshot = await doc.get();

      if (docSnapshot.exists) {
        await doc.delete();
      } else {
        await doc.set(movie.toJson()); 
      }
      getFavorites(); // Refresh el list
    } catch (e) {
      emit(FavoritesError("Update failed: $e"));
    }
  }

  // 🔥 Helper: Check law el film favorite wala la2
  bool isFavorite(int movieId) {
    if (state is FavoritesLoaded) {
      return (state as FavoritesLoaded).favorites.any((m) => m.id == movieId);
    }
    return false;
  }
}