import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/source_data_concrete/profile_data_source.dart';
import 'package:movie/domain/entity/profile_entity.dart';
import 'package:movie/domain/repository_concrete/profile_repository.dart';

import '../../domain/entity/movie_entity.dart';
@Injectable(as:ProfileRepository )
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileDataSource profileDataSource;

  ProfileRepositoryImpl({required this.profileDataSource});

  @override
  Future<Either<String, ProfileEntity>> getProfile(String token) async {
    var result = await profileDataSource.getProfile(token);

    return result.map(
      (profileModel) => profileModel.toEntity(),
    );
  }

  @override
  Future<String> deleteAccount(String token) async {
    return await profileDataSource.deleteAccount(token);
  }

  @override
  Future<Either<String, List<MovieEntity>>> getAllFavouriteMovies(
      String token) async {
    final result = await profileDataSource.getAllFavouriteMovies(token);

    return result.map(
      (favouriteMovieList) => favouriteMovieList
          .map(
            (model) => MovieEntity(
              id: int.tryParse(model.movieId ?? '') ?? 0,
              image: model.imageUrl ?? '',
              rating: model.rating ?? 0.0,
            ),
          )
          .toList(),
    );
  }

  @override
  Future<String> updateData(
      String token, String name, int avatarId, String phone) async {
    return await profileDataSource.updateData(token, name, avatarId, phone);
  }
}
