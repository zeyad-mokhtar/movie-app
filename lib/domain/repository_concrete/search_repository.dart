import 'package:dartz/dartz.dart';
import 'package:movie/domain/entity/hometab_entity.dart';

abstract class SearchRepository{


  Future<Either<String,List<HomeTabEntity>>>search(String query);

}