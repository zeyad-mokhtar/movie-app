import 'package:dartz/dartz.dart';
import 'package:movie/data/source_data_concrete/browse_data_source.dart';
import 'package:movie/domain/entity/hometab_entity.dart';
import 'package:movie/domain/repository_concrete/browse_repository.dart';

class BrowseRepositoryImpl implements BrowseRepository{
  BrowseDataSource browseDataSource;
  BrowseRepositoryImpl({required this.browseDataSource});

  @override
  Future<Either<String, List<HomeTabEntity>>> browseMovie(String genre) async{

   var result= await  browseDataSource.browseMovies(genre);



   return result.map((r) => r.map((e) {
     return HomeTabEntity(id: e.id!, image: e.largeCoverImage??'', rating: e.rating??0.0);
   },).toList(),);
  
  }

}