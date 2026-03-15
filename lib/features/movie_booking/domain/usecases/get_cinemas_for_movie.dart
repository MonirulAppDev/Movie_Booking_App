import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/cinema.dart';
import '../repositories/movie_repository.dart';

class GetCinemasForMovie implements UseCase<List<Cinema>, String> {
  final MovieRepository repository;

  GetCinemasForMovie(this.repository);

  @override
  Future<Either<Failure, List<Cinema>>> call(String movieId) async {
    return await repository.getCinemasForMovie(movieId);
  }
}
