import 'package:dartz/dartz.dart';
import 'package:movie/data/models/home_tab/movie_data_model.dart';
import 'package:movie/data/source_data_concrete/search_data_source.dart';
import 'package:movie/domain/entity/hometab_entity.dart';
import 'package:movie/domain/repository_concrete/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchDataSource searchDataSource;

  SearchRepositoryImpl({required this.searchDataSource});

  @override
  Future<Either<String, List<HomeTabEntity>>> search(String query) async {
    final result = await searchDataSource.search(query);

  return result.map(
    (r) => r.map(
      (e) {
        return HomeTabEntity(id: e.id!, image: e.largeCoverImage??'', rating: e.rating??0.0);
      },
    ).toList(),
  );
  }
}
