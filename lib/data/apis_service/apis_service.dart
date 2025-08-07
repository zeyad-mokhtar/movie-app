import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:movie/data/models/favourite_model/get_all_favourite_movie_response.dart';
import 'package:movie/data/models/favourite_model/movie_favourite_response.dart';
import 'package:movie/data/models/home_tab/movie_data_model_response.dart';
import 'package:movie/data/models/movie_details/movie_details_model.dart';
import 'package:movie/data/models/movie_details/movie_details_reponse.dart';
import 'package:movie/data/models/movie_suggestions/similar_movie_model.dart';
import 'package:movie/data/models/movie_suggestions/similar_movie_response.dart';
import 'package:movie/data/models/profile/profile_response.dart';

import '../models/favourite_model/favourite_movie_model.dart';
import '../models/home_tab/movie_data_model.dart';
import '../models/login/user_login_request.dart';
import '../models/login/user_login_response.dart';
import '../models/profile/profile_data_model.dart';
import '../models/register/user_regester_request.dart';
import '../models/register/user_regester_response.dart';

@singleton
class ApisService {
  /// Auth
  Future<Either<String, UserRegisterResponse>> regesterUser(
      UserRegesterRequest regesterRequest) async {
    const String baseUrl = 'https://route-movie-apis.vercel.app/';
    const String regesterEndPoint = 'auth/register';
    Uri url = Uri.parse(baseUrl + regesterEndPoint);
    try {
      http.Response response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(regesterRequest.toJson()),
      );

      var json = jsonDecode(response.body);
      UserRegisterResponse userResponse = UserRegisterResponse.fromJson(json);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return right(userResponse);
      } else {
        return left(userResponse.message);
      }
    } catch (e) {
      return left(" check network connection");
    }
  }

  Future<Either<String, UserLoginResponse>> login(
      UserLoginRequest loginRequest) async {
    const String baseUrl = 'https://route-movie-apis.vercel.app/';
    const String loginEndPoint = 'auth/login';
    try {
      Uri url = Uri.parse(baseUrl + loginEndPoint);
      http.Response response = await http.post(url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(loginRequest.toJson()));
      var json = jsonDecode(response.body);
      UserLoginResponse userResponse = UserLoginResponse.fromJson(json);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return right(userResponse);
      } else {
        return left(userResponse.message!);
      }
    } catch (e) {
      return left(" check network connection");
    }
  }

  /// home tab
  Future<Either<String, List<MovieDataModel>>> getMovie(
      {String genre = '', int limit = 20, String sortedby = ''}) async {
    try {
      Uri url = Uri.parse(
          "https://yts.mx/api/v2/list_movies.json?genre=$genre&limit=$limit&sort_by=$sortedby");
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      MovieResponse movieResponse = MovieResponse.fromJson(json);
      if (response.statusCode == 200) {
        return right(movieResponse.movies);
      } else {
        return left(movieResponse.statusMessage);
      }
    } catch (e) {
      return left(" check network connection");
    }
  }

  /// Movie Details
  Future<Either<String, MovieDetailsModel>> getMovieDetails(
      {required int movieId,
      bool withImage = false,
      bool withCast = false}) async {
    try {
      Uri url = Uri.parse(
          "https://yts.mx/api/v2/movie_details.json?movie_id=$movieId&with_images=$withImage&with_cast=$withCast");
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);

        MovieDetailsResponse movieDetailsResponse =
            MovieDetailsResponse.fromJson(json);
        if (movieDetailsResponse.status == 'ok' &&
            movieDetailsResponse.movie != null) {
          return right(movieDetailsResponse.movie!);
        } else {
          return left(movieDetailsResponse.statusMessage);
        }
      }
    } catch (e) {
      return left(e.toString());
    }

    return left('Unexpected error occurred');
  }

  /// similar movie
  Future<Either<String, List<SimilarMovieModel>>> getMovieSimilar(
      int movieId) async {
    try {
      Uri url = Uri.parse(
          "https://yts.mx/api/v2/movie_suggestions.json?movie_id=$movieId");
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        SimilarMoviesResponse similarMovie =
            SimilarMoviesResponse.fromJson(json);

        if (similarMovie.status == "ok" && similarMovie.moviesSimlar != null) {
          return right(similarMovie.moviesSimlar);
        } else {
          return left(similarMovie.statusMessage);
        }
      }
    } catch (e) {
      return left(e.toString());
    }
    return left('Unexpected error occurred');
  }

  /// search
  Future<Either<String, List<MovieDataModel>>> search(
      {String query = ''}) async {
    try {
      Uri url =
          Uri.parse("https://yts.mx/api/v2/list_movies.json?query_term=$query");
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      MovieResponse movieResponse = MovieResponse.fromJson(json);
      if (response.statusCode == 200) {
        return right(movieResponse.movies);
      } else {
        return left(movieResponse.statusMessage);
      }
    } catch (e) {
      return left(" check network connection");
    }
  }

  /// profile
  Future<Either<String, ProfileDataModel>> getProfile(String token) async {
    try {
      Uri url = Uri.parse("https://route-movie-apis.vercel.app/profile");
      var response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      var json = jsonDecode(response.body);
      ProfileResponse profileResponse = ProfileResponse.fromJson(json);

      if (response.statusCode == 200) {
        return right(profileResponse.data);
      } else {
        return left(profileResponse.message);
      }
    } catch (e) {
      return left(e.toString());
    }
  }

  /// fav Movies
  Future<Either<String, FavouriteMovieModel>> addMovieToWishList(
      String token, FavouriteMovieModel movieRequest) async {
    try {
      Uri url = Uri.parse("https://route-movie-apis.vercel.app/favorites/add");

      var response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(movieRequest.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        var json = jsonDecode(response.body);
        FavouriteMovieResponse favouriteMovieResponse =
            FavouriteMovieResponse.fromJson(json);

        if (favouriteMovieResponse.message ==
            "Added to favourite successfully") {
          return right(favouriteMovieResponse.data);
        } else {
          return left(favouriteMovieResponse.message);
        }
      } else {
        return left("Error ${response.statusCode}: ${response.body}");
      }
    } catch (e) {
      return left(e.toString());
    }
  }

  /// removeMovie
  Future<String> removeMovie(String token, String movieId) async {
    Uri url = Uri.parse(
        "https://route-movie-apis.vercel.app/favorites/remove/$movieId");

    try {
      var response = await http.delete(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      final json = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return json["message"] ?? "Movie deleted successfully.";
      } else {
        return json["message"] ?? "Failed to delete movie.";
      }
    } catch (e) {
      return "An error occurred: $e";
    }
  }

  /// isMovieFav
  Future<bool> isMovieFavorite(String token, String movieId) async {
    final Uri url = Uri.parse(
        'https://route-movie-apis.vercel.app/favorites/is-favorite/$movieId');

    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return json["data"] ?? false;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  ///getAllFavouriteMovie
  Future<Either<String, List<FavouriteMovieModel>>> getAllFavouriteMovie(
      String token) async {
    Uri url = Uri.parse("https://route-movie-apis.vercel.app/favorites/all");
    try {
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        GetAllFavouriteMovieResponse getAllFavouriteMovieResponse =
            GetAllFavouriteMovieResponse.fromJson(json);

        if (getAllFavouriteMovieResponse.message ==
            "favourites fetched successfully") {
          return right(getAllFavouriteMovieResponse.data);
        } else {
          return left(getAllFavouriteMovieResponse.message);
        }
      }
    } catch (e) {
      return left("Error:$e");
    }

    return left('Unexpected error occurred');
  }

  /// deleteAccount
  Future<String> deleteAccount(String token) async {
    Uri url = Uri.parse("https://route-movie-apis.vercel.app/profile");

    try {
      final response = await http.delete(
        url,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return json["message"];
      } else {
        final json = jsonDecode(response.body);
        final errorMessage = json["message"] ?? "Delete failed";
        print("Delete failed: $errorMessage");
        return errorMessage;
      }
    } catch (e) {
      print("Exception during delete: $e");
      return "Something went wrong";
    }
  }

  /// update data
  Future<String> updateData(
      String token, String name, int avatarId, String phone) async {
    Uri url = Uri.parse("https://route-movie-apis.vercel.app/profile");
    try {
      var response = await http.patch(url,
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            "name": name,
            "phone": phone,
            "avaterId": avatarId,
          }));
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        return json["message"];
      } else {
        var json = jsonDecode(response.body);
        return json["message"];
      }
    } catch (e) {
      return "Something went wrong";
    }
  }
}
