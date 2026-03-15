import 'package:equatable/equatable.dart';

abstract class MovieBookingEvent extends Equatable {
  const MovieBookingEvent();

  @override
  List<Object?> get props => [];
}

class GetMoviesEvent extends MovieBookingEvent {}

class SelectMovieEvent extends MovieBookingEvent {
  final String movieId;
  const SelectMovieEvent(this.movieId);

  @override
  List<Object?> get props => [movieId];
}

class SelectCinemaEvent extends MovieBookingEvent {
  final String cinemaId;
  const SelectCinemaEvent(this.cinemaId);

  @override
  List<Object?> get props => [cinemaId];
}

class SelectShowTimeEvent extends MovieBookingEvent {
  final String showTime;
  const SelectShowTimeEvent(this.showTime);

  @override
  List<Object?> get props => [showTime];
}

class ToggleSeatEvent extends MovieBookingEvent {
  final String seatId;
  const ToggleSeatEvent(this.seatId);

  @override
  List<Object?> get props => [seatId];
}
