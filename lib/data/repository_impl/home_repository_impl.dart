import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';



import '../../domain/entity/movie_entity.dart';
import '../../domain/repository_concrete/home_repository.dart';
import '../source_data_concrete/home_data_source.dart';

@Injectable(as: HomeTabRepository)
class HomeTabRepositoryImpl implements HomeTabRepository {
  HomeTabDataSource homeTabDataSource;
@factoryMethod
  HomeTabRepositoryImpl({required this.homeTabDataSource});

  @override
  Future<Either<String, List<MovieEntity>>> getHomeMovie({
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
          return MovieEntity(
              id: model.id!,
              image: model.largeCoverImage ?? '',
              rating: model.rating ?? 0.0);
        },
      ).toList(),
    );
  }
}
