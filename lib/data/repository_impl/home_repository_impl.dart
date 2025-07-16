import 'package:dartz/dartz.dart';


import 'package:movie/domain/entity/hometab_entity.dart';

import '../../domain/repository_concrete/home_repository.dart';
import '../source_data_concrete/home_data_source.dart';


class HomeTabRepositoryImpl implements HomeTabRepository {
  HomeTabDataSource homeTabDataSource;

  HomeTabRepositoryImpl({required this.homeTabDataSource});

  @override
  Future<Either<String, List<HomeTabEntity>>> getHomeMovie({
    String genre = '',
    int limit = 20,
    String sortedby = '',
  }) async {
    var result = await homeTabDataSource.getHomeMovie(
      genre: genre,
      limit: limit,
      sortedby: sortedby,
    );
    return result.map(
      (movieList) => movieList.map(
        (model) {
          return HomeTabEntity(
              id: model.id!,
              image: model.largeCoverImage ?? '',
              rating: model.rating ?? 0.0);
        },
      ).toList(),
    );
  }
}
