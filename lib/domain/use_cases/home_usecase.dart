import 'package:dartz/dartz.dart';

import '../entity/hometab_entity.dart';
import '../repository_concrete/home_repository.dart';

class HomeTabUseCase {
  HomeTabRepository homeTabRepository;

  HomeTabUseCase({required this.homeTabRepository});

  Future<Either<String, List<HomeTabEntity>>> invoke(
      {String genre = '', int limit = 20, String sortedBy = 'year'}) async {
    return await homeTabRepository.getHomeMovie(
        genre: genre, limit: limit, sortedby: sortedBy);
  }
}
