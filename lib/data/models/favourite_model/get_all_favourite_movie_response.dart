import 'favourite_movie_model.dart';

class GetAllFavouriteMovieResponse{
  String message;
  List<FavouriteMovieModel>data;
  GetAllFavouriteMovieResponse({required this.data,required this.message});
  factory GetAllFavouriteMovieResponse.fromJson(Map<String, dynamic> json) {
    return GetAllFavouriteMovieResponse(
      message: json['message'],
      data: (json['data'] as List)
          .map((item) => FavouriteMovieModel.fromJson(item))
          .toList(),
    );
  }
}