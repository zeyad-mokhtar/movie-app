import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/apis_service/apis_service.dart';
import 'package:movie/data/models/home_tab/movie_data_model.dart';
import 'package:movie/data/source_data_concrete/browse_data_source.dart';
@Injectable(as:BrowseDataSource)
class BrowseDataSourceApiImpl implements BrowseDataSource {
  ApisService apisService;
@factoryMethod
  BrowseDataSourceApiImpl({required this.apisService});

  @override
  Future<Either<String, List<MovieDataModel>>> browseMovies(
      String genre) async {
    return await apisService.getMovie(genre: genre);
  }
}
