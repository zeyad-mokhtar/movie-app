import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/apis_service/apis_service.dart';
import 'package:movie/data/models/home_tab/movie_data_model.dart';

import '../source_data_concrete/home_data_source.dart';
@Injectable(as:HomeTabDataSource )
class HomeTabDataSourceApiImpl implements HomeTabDataSource {
ApisService apisService;
@factoryMethod
HomeTabDataSourceApiImpl({required this.apisService});
  @override
  Future<Either<String, List<MovieDataModel>>> getHomeMovie(
      {String genre = '', int limit = 20, String sortedby = ''}) async{
    return await apisService.getMovie(genre: genre,limit: limit,sortedby: sortedby);
  }
}
