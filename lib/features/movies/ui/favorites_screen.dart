import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_explorer_app/features/favorites/logic/favorites_cubit.dart';
import 'package:movie_explorer_app/features/movies/ui/details_screen.dart';
import 'package:movie_explorer_app/core/api/api_constants.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Awel ma nefta7 el screen, n-geeb el data mn Firestore
    context.read<FavoritesCubit>().getFavorites();

    return Scaffold(
      appBar: AppBar(title: const Text("My Favorites ❤️")),
      // --- HNA EL TA3DEEL EL MOHEM ---
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoading) {
            return const Center(child: CircularProgressIndicator(color: Colors.red));
          }

          if (state is FavoritesError) {
            return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
          }

          if (state is FavoritesLoaded) {
            final favorites = state.favorites;

            if (favorites.isEmpty) {
              return const Center(child: Text("No favorites yet. Start exploring!"));
            }

            return ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final movie = favorites[index];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      "${ApiConstants.imageBaseUrl}${movie.posterPath}",
                      width: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                    ),
                  ),
                  title: Text(movie.title),
                  subtitle: Text("⭐ ${movie.voteAverage.toStringAsFixed(1)}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      context.read<FavoritesCubit>().toggleFavorite(movie);
                    },
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DetailsScreen(movie: movie)),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}