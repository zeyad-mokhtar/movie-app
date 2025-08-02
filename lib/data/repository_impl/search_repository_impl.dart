import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/source_data_concrete/search_data_source.dart';
import 'package:movie/domain/repository_concrete/search_repository.dart';

import '../../domain/entity/movie_entity.dart';
@Injectable(as:SearchRepository )
class SearchRepositoryImpl implements SearchRepository {
  final SearchDataSource searchDataSource;
@factoryMethod
  SearchRepositoryImpl({required this.searchDataSource});

  @override
  Future<Either<String, List<MovieEntity>>> search(String query) async {
    final result = await searchDataSource.search(query);

  return result.map(
    (r) => r.map(
      (e) {
        return MovieEntity(id: e.id!, image: e.largeCoverImage??'', rating: e.rating??0.0);
      },
    ).toList(),
  );
  }
}
