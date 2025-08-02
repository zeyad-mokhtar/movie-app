import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/source_data_concrete/browse_data_source.dart';
import 'package:movie/domain/repository_concrete/browse_repository.dart';

import '../../domain/entity/movie_entity.dart';
@Injectable(as: BrowseRepository)
class BrowseRepositoryImpl implements BrowseRepository{
  BrowseDataSource browseDataSource;
  @factoryMethod
  BrowseRepositoryImpl({required this.browseDataSource});

  @override
  Future<Either<String, List<MovieEntity>>> browseMovie(String genre) async{

   var result= await  browseDataSource.browseMovies(genre);



   return result.map((r) => r.map((e) {
     return MovieEntity(id: e.id!, image: e.largeCoverImage??'', rating: e.rating??0.0);
   },).toList(),);
  
  }

}