import 'package:dartz/dartz.dart';
import 'package:movie/data/apis_service/apis_service.dart';
import 'package:movie/data/models/home_tab/movie_data_model.dart';
import 'package:movie/data/source_data_concrete/search_data_source.dart';

class SearchDataSourceApiImpl implements SearchDataSource {
  ApisService apisService;

  SearchDataSourceApiImpl({required this.apisService});

  @override
  Future<Either<String, List<MovieDataModel>>> search(String query) async {
    return await apisService.search(query: query);
  }
}
