import 'package:hive/hive.dart';

part 'movie_model.g.dart'; 

@HiveType(typeId: 0) // Unique ID lel model da
class MovieModel {
  @HiveField(0)
  final int id;
  
  @HiveField(1)
  final String title;
  
  @HiveField(2)
  final String posterPath;
  
  @HiveField(3)
  final String overview;
  
  @HiveField(4)
  final double voteAverage;

  MovieModel({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.overview,
    required this.voteAverage,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
  return MovieModel(
    id: json['id'] ?? 0, 
    title: json['title'] ?? json['name'] ?? 'No Title', 
    posterPath: json['poster_path'] ?? '', 
    overview: json['overview'] ?? 'No Description Available',
    voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0, 
  );
}
}