import 'package:equatable/equatable.dart';
import '../../domain/entities/movie.dart';
import '../../domain/entities/cinema.dart';

abstract class MovieBookingState extends Equatable {
  const MovieBookingState();

  @override
  List<Object?> get props => [];
}

class MovieInitial extends MovieBookingState {}

class MovieLoading extends MovieBookingState {}

class MovieLoaded extends MovieBookingState {
  final List<Movie> movies;
  const MovieLoaded(this.movies);

  @override
  List<Object?> get props => [movies];
}

class MovieError extends MovieBookingState {
  final String message;
  const MovieError(this.message);

  @override
  List<Object?> get props => [message];
}

class MovieBookingInProgress extends MovieBookingState {
  final Movie? selectedMovie;
  final List<Cinema>? cinemas;
  final String? selectedCinemaId;
  final String? selectedShowTime;
  final List<String> selectedSeats;

  const MovieBookingInProgress({
    this.selectedMovie,
    this.cinemas,
    this.selectedCinemaId,
    this.selectedShowTime,
    this.selectedSeats = const [],
  });

  MovieBookingInProgress copyWith({
    Movie? selectedMovie,
    List<Cinema>? cinemas,
    String? selectedCinemaId,
    String? selectedShowTime,
    List<String>? selectedSeats,
  }) {
    return MovieBookingInProgress(
      selectedMovie: selectedMovie ?? this.selectedMovie,
      cinemas: cinemas ?? this.cinemas,
      selectedCinemaId: selectedCinemaId ?? this.selectedCinemaId,
      selectedShowTime: selectedShowTime ?? this.selectedShowTime,
      selectedSeats: selectedSeats ?? this.selectedSeats,
    );
  }

  @override
  List<Object?> get props => [
        selectedMovie,
        cinemas,
        selectedCinemaId,
        selectedShowTime,
        selectedSeats,
      ];
}
