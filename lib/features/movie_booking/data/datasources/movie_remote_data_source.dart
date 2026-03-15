import '../models/movie_model.dart';
import '../models/cinema_model.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getNowPlayingMovies();
  Future<List<CinemaModel>> getCinemas(String movieId);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  @override
  Future<List<MovieModel>> getNowPlayingMovies() async {
    // Mocking network delay
    await Future.delayed(const Duration(seconds: 1));
    return [
      const MovieModel(
        id: '1',
        title: 'Dune: Part Two',
        posterPath: 'https://image.tmdb.org/t/p/w500/8b8R8lS9NSC9oQhCORMK9BEUr9l.jpg',
        backdropPath: 'https://image.tmdb.org/t/p/original/9vpx9P779IQuD6v8S6f4W8l6A7t.jpg',
        synopsis: "Paul Atreides unites with Chani and the Fremen while on a warpath of revenge against the conspirators who destroyed his family. Facing a choice between the love of his life and the fate of the known universe, he endeavors to prevent a terrible future only he can foresee.",
        rating: 4.8,
        genres: ['Action', 'Adventure', 'Sci-Fi'],
        duration: '2h 46m',
        director: 'Denis Villeneuve',
        cast: ['Timothée Chalamet', 'Zendaya', 'Rebecca Ferguson'],
      ),
      const MovieModel(
        id: '2',
        title: 'The Batman',
        posterPath: 'https://image.tmdb.org/t/p/w500/74xTEgt7R36FpZuB7Y7Z2fhU6tB.jpg',
        backdropPath: 'https://image.tmdb.org/t/p/original/5P8BM0sLbsvXmX4QpP3Ipk69Uxl.jpg',
        synopsis: "The Batman follows billionaire Bruce Wayne in his second year as a masked vigilante fighting crime in Gotham City. After a series of cryptic clues lead him into the city's corrupt underbelly, Batman must face a sadistic serial killer known as the Riddler.",
        rating: 4.7,
        genres: ['Action', 'Crime', 'Drama'],
        duration: '2h 56m',
        director: 'Matt Reeves',
        cast: ['Robert Pattinson', 'Zoë Kravitz', 'Jeffrey Wright'],
      ),
      const MovieModel(
        id: '3',
        title: 'Spider-Man: Across the Spider-Verse',
        posterPath: 'https://image.tmdb.org/t/p/w500/8Vt4t9vRzzU1MDpBKSfszPyY1e9.jpg',
        backdropPath: 'https://image.tmdb.org/t/p/original/8Vt4t9vRzzU1MDpBKSfszPyY1e9.jpg',
        synopsis: "Miles Morales catapults across the Multiverse, where he encounters a team of Spider-People charged with protecting its very existence. When the heroes clash on how to handle a new threat, Miles must redefine what it means to be a hero.",
        rating: 4.9,
        genres: ['Animation', 'Action', 'Adventure'],
        duration: '2h 20m',
        director: 'Joaquim Dos Santos',
        cast: ['Shameik Moore', 'Hailee Steinfeld', 'Oscar Isaac'],
      ),
    ];
  }

  @override
  Future<List<CinemaModel>> getCinemas(String movieId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      const CinemaModel(
        id: 'c1',
        name: 'Grand Cineplex',
        location: 'Downtown, Mall of Asia',
        showTimes: ['10:00 AM', '01:30 PM', '04:00 PM', '07:30 PM', '10:00 PM'],
      ),
      const CinemaModel(
        id: 'c2',
        name: 'Starlight Cinema',
        location: 'Green Valley, Sector 4',
        showTimes: ['11:30 AM', '02:45 PM', '06:00 PM', '09:15 PM'],
      ),
    ];
  }
}
