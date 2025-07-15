import 'package:dartz/dartz.dart';
import 'package:movie/data/models/home_tab/movie_data_model.dart';
import 'package:movie/data/source_data_concrete/search_data_source.dart';
import 'package:movie/domain/repository_concrete/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchDataSource searchDataSource;

  SearchRepositoryImpl({required this.searchDataSource});

  @override
  Future<Either<String, List<MovieDataModel>>> search(String query) async {
    final result = await searchDataSource.search(query);

    return result.fold(
      (failure) {
        print("Search failed: $failure");
        return Left("An error occurred during the search: $failure");
      },
      (movies) {
        if (movies.isEmpty) {
          return Left("There are no results for this search");
        } else {
          return Right(movies);
        }
      },
    );
  }
}
