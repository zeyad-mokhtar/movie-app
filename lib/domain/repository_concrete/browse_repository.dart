import 'package:dartz/dartz.dart';
import 'package:movie/domain/entity/hometab_entity.dart';

abstract class BrowseRepository {

  Future<Either<String,List<HomeTabEntity>>>browseMovie(String genre);


}