import 'package:hive/hive.dart';

part 'movie_model.g.dart'; // Lazim de law lsa b-test5demy Hive

@HiveType(typeId: 0)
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
  @HiveField(5)
  final String releaseDate;

  MovieModel({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.overview,
    required this.voteAverage,
    required this.releaseDate,
  });

  // --- From JSON (Firestore -> Model) ---
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      // Esta5demna (??) 3shan law el field f Firebase fady el app m-y-crash-sh
      id: json['id'] ?? 0,
      title: json['title'] ?? 'No Title',
      posterPath: json['poster_path'] ?? '',
      overview: json['overview'] ?? 'No Description Available',
      // Firestore by-read el numbers k-enha 'num', lazim n-7awelha le double
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      releaseDate: json['release_date'] ?? 'N/A',
    );
  }

  // --- To JSON (Model -> Firestore) ---
  // De mohema giddan 3shan favorites f Firestore
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'poster_path': posterPath,
      'overview': overview,
      'vote_average': voteAverage,
      'release_date': releaseDate,
    };
  }
}