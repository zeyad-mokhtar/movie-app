import 'package:dartz/dartz.dart';


import '../entity/movie_entity.dart';

abstract class SearchRepository{


  Future<Either<String,List<MovieEntity>>>search(String query);

}