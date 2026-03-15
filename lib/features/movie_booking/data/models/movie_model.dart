import '../../domain/entities/movie.dart';

class MovieModel extends Movie {
  const MovieModel({
    required super.id,
    required super.title,
    required super.posterPath,
    required super.backdropPath,
    required super.synopsis,
    required super.rating,
    required super.genres,
    required super.duration,
    required super.director,
    required super.cast,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'],
      posterPath: json['posterPath'],
      backdropPath: json['backdropPath'],
      synopsis: json['synopsis'],
      rating: (json['rating'] as num).toDouble(),
      genres: List<String>.from(json['genres']),
      duration: json['duration'],
      director: json['director'],
      cast: List<String>.from(json['cast']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'posterPath': posterPath,
      'backdropPath': backdropPath,
      'synopsis': synopsis,
      'rating': rating,
      'genres': genres,
      'duration': duration,
      'director': director,
      'cast': cast,
    };
  }
}
