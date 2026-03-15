import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  final String id;
  final String title;
  final String posterPath;
  final String backdropPath;
  final String synopsis;
  final double rating;
  final List<String> genres;
  final String duration;
  final String director;
  final List<String> cast;

  const Movie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.backdropPath,
    required this.synopsis,
    required this.rating,
    required this.genres,
    required this.duration,
    required this.director,
    required this.cast,
  });

  @override
  List<Object?> get props => [id, title, rating];
}
