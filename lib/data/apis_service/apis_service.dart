import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../models/login/user_login_request.dart';
import '../models/login/user_login_response.dart';
import '../models/register/user_regester_request.dart';
import '../models/register/user_regester_response.dart';



class ApisService {
  static Future<Either<String, UserRegisterResponse>> regesterUser(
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
      // print(response.statusCode);
      // print(response.body);

      var json = jsonDecode(response.body);
      UserRegisterResponse userResponse = UserRegisterResponse.fromJson(json);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return right(userResponse);
      } else {
        return left(userResponse.message);
      }
    } catch (e) {
      return left(e.toString());
    }
  }

  static Future<Either<String, UserLoginResponse>> login(
      UserLoginRequest loginRequest) async {
    const String baseUrl = 'https://route-movie-apis.vercel.app/';
    const String loginEndPoint = 'auth/login';
    try {
      Uri url = Uri.parse(baseUrl + loginEndPoint);
      http.Response response = await http.post(url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(loginRequest.toJson()));
      log('${response.body}');
      log('${response.statusCode}');
      var json = jsonDecode(response.body);
      UserLoginResponse userResponse = UserLoginResponse.fromJson(json);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return right(userResponse);
      } else {
        return left(userResponse.message!);
      }
    } catch (e) {
      return left(e.toString());
    }
  }
}
