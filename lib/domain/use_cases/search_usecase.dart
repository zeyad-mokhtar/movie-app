import 'package:dartz/dartz.dart';
import 'package:movie/domain/entity/hometab_entity.dart';
import 'package:movie/domain/repository_concrete/search_repository.dart';

class SearchUseCase{

  SearchRepository searchRepository;
  SearchUseCase({required this.searchRepository});

  Future<Either<String,List<HomeTabEntity>>>invoke(String query)async{
  return await searchRepository.search(query);



  }


}