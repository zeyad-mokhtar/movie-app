import 'package:dartz/dartz.dart';

import '../models/favourite_model/favourite_movie_model.dart';
import '../models/profile/profile_data_model.dart';

abstract class ProfileDataSource {
  Future<Either<String, ProfileDataModel>> getProfile(String token);

  Future<Either<String, List<FavouriteMovieModel>>> getAllFavouriteMovies(
      String token);

  Future<String> deleteAccount(String token);

  Future<String> updateData(
      String token, String name, int avatarId, String phone);
}
