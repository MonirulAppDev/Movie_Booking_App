import 'package:get_it/get_it.dart';
import 'features/movie_booking/data/datasources/movie_remote_data_source.dart';
import 'features/movie_booking/data/repositories/movie_repository_impl.dart';
import 'features/movie_booking/domain/repositories/movie_repository.dart';
import 'features/movie_booking/domain/usecases/get_cinemas_for_movie.dart';
import 'features/movie_booking/domain/usecases/get_now_playing_movies.dart';
import 'features/movie_booking/presentation/bloc/movie_booking_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Movie Booking
  
  // Bloc
  sl.registerFactory(
    () => MovieBookingBloc(
      getNowPlayingMovies: sl(),
      getCinemasForMovie: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetNowPlayingMovies(sl()));
  sl.registerLazySingleton(() => GetCinemasForMovie(sl()));

  // Repository
  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSourceImpl(),
  );
}
