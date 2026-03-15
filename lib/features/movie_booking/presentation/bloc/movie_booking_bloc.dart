import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_theater_booking/core/usecases/usecase.dart';
import 'package:movie_theater_booking/features/movie_booking/domain/usecases/get_cinemas_for_movie.dart';
import 'package:movie_theater_booking/features/movie_booking/domain/usecases/get_now_playing_movies.dart';
import 'movie_booking_event.dart';
import 'movie_booking_state.dart';

class MovieBookingBloc extends Bloc<MovieBookingEvent, MovieBookingState> {
  final GetNowPlayingMovies getNowPlayingMovies;
  final GetCinemasForMovie getCinemasForMovie;

  MovieBookingBloc({
    required this.getNowPlayingMovies,
    required this.getCinemasForMovie,
  }) : super(MovieInitial()) {
    on<GetMoviesEvent>(_onGetMovies);
    on<SelectMovieEvent>(_onSelectMovie);
    on<SelectCinemaEvent>(_onSelectCinema);
    on<SelectShowTimeEvent>(_onSelectShowTime);
    on<ToggleSeatEvent>(_onToggleSeat);
  }

  Future<void> _onGetMovies(
    GetMoviesEvent event,
    Emitter<MovieBookingState> emit,
  ) async {
    emit(MovieLoading());
    final result = await getNowPlayingMovies(NoParams());
    result.fold(
      (failure) => emit(MovieError(failure.message)),
      (movies) => emit(MovieLoaded(movies)),
    );
  }

  Future<void> _onSelectMovie(
    SelectMovieEvent event,
    Emitter<MovieBookingState> emit,
  ) async {
    final currentState = state;
    if (currentState is MovieLoaded) {
      final movie = currentState.movies.firstWhere((m) => m.id == event.movieId);
      emit(MovieBookingInProgress(selectedMovie: movie));
      
      final cinemasResult = await getCinemasForMovie(event.movieId);
      cinemasResult.fold(
        (failure) => emit(MovieError(failure.message)),
        (cinemas) {
          if (state is MovieBookingInProgress) {
            emit((state as MovieBookingInProgress).copyWith(cinemas: cinemas));
          }
        },
      );
    }
  }

  void _onSelectCinema(
    SelectCinemaEvent event,
    Emitter<MovieBookingState> emit,
  ) {
    if (state is MovieBookingInProgress) {
      emit((state as MovieBookingInProgress).copyWith(
        selectedCinemaId: event.cinemaId,
        selectedShowTime: null, // Reset showtime when cinema changes
      ));
    }
  }

  void _onSelectShowTime(
    SelectShowTimeEvent event,
    Emitter<MovieBookingState> emit,
  ) {
    if (state is MovieBookingInProgress) {
      emit((state as MovieBookingInProgress).copyWith(selectedShowTime: event.showTime));
    }
  }

  void _onToggleSeat(
    ToggleSeatEvent event,
    Emitter<MovieBookingState> emit,
  ) {
    if (state is MovieBookingInProgress) {
      final currentState = state as MovieBookingInProgress;
      final seats = List<String>.from(currentState.selectedSeats);
      if (seats.contains(event.seatId)) {
        seats.remove(event.seatId);
      } else {
        seats.add(event.seatId);
      }
      emit(currentState.copyWith(selectedSeats: seats));
    }
  }
}
