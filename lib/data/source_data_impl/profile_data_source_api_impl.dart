import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/apis_service/apis_service.dart';
import 'package:movie/data/models/favourite_model/favourite_movie_model.dart';
import 'package:movie/data/models/profile/profile_data_model.dart';
import 'package:movie/data/source_data_concrete/profile_data_source.dart';
@Injectable(as: ProfileDataSource)
class ProfileDataSourceApiImpl implements ProfileDataSource {
  final ApisService apisService;
@factoryMethod
  ProfileDataSourceApiImpl({required this.apisService});

  @override
  Future<Either<String, ProfileDataModel>> getProfile(String token) async {
    return await apisService.getProfile(token);
  }

  @override
  Future<String> deleteAccount(String token)async {
return await apisService.deleteAccount(token);
  }

  @override
  Future<Either<String, List<FavouriteMovieModel>>> getAllFavouriteMovies(String token) async{
return await apisService.getAllFavouriteMovie(token);
  }

  @override
  Future<String> updateData(String token, String name, int avatarId, String phone) async{
return await apisService.updateData(token, name, avatarId, phone);
  }
}
