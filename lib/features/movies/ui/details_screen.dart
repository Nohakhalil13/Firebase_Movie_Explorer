import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/movie_model.dart';
import '../../../core/api/api_constants.dart';
import '../../favorites/logic/favorites_cubit.dart'; 

class DetailsScreen extends StatelessWidget {
  final MovieModel movie;

  const DetailsScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Movie Poster with Back Button
            Stack(
              children: [
                Image.network(
                  "${ApiConstants.imageBaseUrl}${movie.posterPath}",
                  width: double.infinity,
                  height: 450,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                      Container(height: 450, color: Colors.grey, child: Icon(Icons.broken_image, size: 100)),
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.black54,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. Title & Rating Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          movie.title,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          "⭐ ${movie.voteAverage.toStringAsFixed(1)}",
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // 3. Overview Header
                  const Text(
                    "Overview", 
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.redAccent)
                  ),
                  const SizedBox(height: 10),
                  Text(
                    movie.overview,
                    style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.white70),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // 4. Add to Favorites Logic with Bloc
                  BlocBuilder<FavoritesCubit, List<MovieModel>>(
                    builder: (context, favorites) {
                      final isFav = context.read<FavoritesCubit>().isFavorite(movie.id);
                      
                      return SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isFav ? Colors.grey[800] : Colors.red,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () {
                            context.read<FavoritesCubit>().toggleFavorite(movie);
                          },
                          icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: Colors.white),
                          label: Text(
                            isFav ? "Remove from Favorites" : "Add to Favorites",
                            style: const TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}