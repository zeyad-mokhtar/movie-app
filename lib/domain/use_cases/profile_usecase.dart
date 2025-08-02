import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/domain/entity/profile_entity.dart';
import 'package:movie/domain/repository_concrete/profile_repository.dart';

import '../entity/movie_entity.dart';

@injectable
class ProfileUseCase {
  ProfileRepository profileRepository;
@factoryMethod
  ProfileUseCase({required this.profileRepository});

  Future<Either<String, ProfileEntity>>  getProfile(String token) {
    return profileRepository.getProfile(token);
  }

  Future<Either<String,List<MovieEntity>>>getFavouriteMovie(String token){
  return    profileRepository.getAllFavouriteMovies(token);
  }

  Future<String>removeAccount(String token){
   return   profileRepository.deleteAccount(token);
  }
  Future<String>updateData(String token,String name,int avatarId,String phone){
    return   profileRepository.updateData(token,name,avatarId,phone,);
  }
}
