import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../entity/movie_entity.dart';
import '../repository_concrete/home_repository.dart';
@injectable
class HomeTabUseCase {
  HomeTabRepository homeTabRepository;
@factoryMethod
  HomeTabUseCase({required this.homeTabRepository});

  Future<Either<String, List<MovieEntity>>> invoke(
      {String genre = '', int limit = 20, String sortedBy = 'year'}) async {
    return await homeTabRepository.getHomeMovie(
        genre: genre, limit: limit, sortedby: sortedBy);
  }
}
