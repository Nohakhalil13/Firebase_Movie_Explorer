import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import '../../../core/api/dio_consumer.dart';
import '../models/movie_model.dart';

abstract class MovieState {}
class MovieInitial extends MovieState {}
class MovieLoading extends MovieState {}
class MovieLoaded extends MovieState { final List<MovieModel> movies; MovieLoaded(this.movies); }
class MovieError extends MovieState { final String message; MovieError(this.message); }

class MovieCubit extends Cubit<MovieState> {
  // Injecting DioConsumer
  final DioConsumer dioConsumer = DioConsumer(dio: Dio());

  MovieCubit() : super(MovieInitial());

  Future<void> getTrendingMovies() async {
    emit(MovieLoading());
    try {
      final data = await dioConsumer.get("trending/movie/day");
      final List results = data['results'];
      
      List<MovieModel> movies = results.map((m) => MovieModel.fromJson(m)).toList();
      emit(MovieLoaded(movies));
    } catch (e) {
      emit(MovieError("Failed to fetch movies: $e"));
    }
  }

  Future<void> searchMovies(String query) async {
  if (query.isEmpty) {
    getTrendingMovies(); // Law el search fady, erga3 lel trending
    return;
  }
  
  emit(MovieLoading());
  try {
    final data = await dioConsumer.get(
      "search/movie", 
      queryParameters: {'query': query}
    );
    final List results = data['results'];
    List<MovieModel> movies = results.map((m) => MovieModel.fromJson(m)).toList();
    emit(MovieLoaded(movies));
  } catch (e) {
    emit(MovieError("No movies found for '$query'"));
  }
}
}