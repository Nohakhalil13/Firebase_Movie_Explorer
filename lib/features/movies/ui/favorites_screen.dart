import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_explorer_app/features/movies/models/movie_model.dart';
import 'package:movie_explorer_app/features/favorites/logic/favorites_cubit.dart';
import 'package:movie_explorer_app/core/api/api_constants.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Favorites ❤️")),
      body: BlocBuilder<FavoritesCubit, List<MovieModel>>(
        builder: (context, favorites) {
          if (favorites.isEmpty) {
            return const Center(
              child: Text("Your favorites list is empty!", style: TextStyle(fontSize: 16)),
            );
          }
          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final movie = favorites[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                color: Colors.grey[900],
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.network(
                      "${ApiConstants.imageBaseUrl}${movie.posterPath}",
                      width: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("⭐ ${movie.voteAverage}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => context.read<FavoritesCubit>().toggleFavorite(movie),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}