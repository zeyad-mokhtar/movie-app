import 'package:dartz/dartz.dart';
import 'package:movie/domain/entity/profile_entity.dart';
import '../entity/movie_entity.dart';


abstract class  ProfileRepository{

  Future<Either<String, ProfileEntity>> getProfile(String token);
  Future<Either<String, List<MovieEntity>>> getAllFavouriteMovies(
      String token);

  Future<String> deleteAccount(String token);

  Future<String> updateData(
      String token, String name, int avatarId, String phone);
}