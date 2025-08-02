import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/domain/repository_concrete/search_repository.dart';

import '../entity/movie_entity.dart';
@injectable
class SearchUseCase{

  SearchRepository searchRepository;
  @factoryMethod
  SearchUseCase({required this.searchRepository});

  Future<Either<String,List<MovieEntity>>>invoke(String query)async{
  return await searchRepository.search(query);



  }


}