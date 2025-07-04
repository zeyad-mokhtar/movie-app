import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:movie/data/models/login/user_login_request.dart';
import 'package:movie/data/models/login/user_login_response.dart';
import 'package:movie/data/models/register/user_regester_request.dart';
import 'package:movie/data/models/register/user_regester_response.dart';


class ApisService {
   Future<Either<String, UserRegisterResponse>> regesterUser(
  
      UserRegesterRequest request) async {
    const String baseUrl = 'https://route-movie-apis.vercel.app/';
    const String regesterEndPoint = 'auth/register';
    Uri url = Uri.parse(baseUrl + regesterEndPoint);
    try {
      http.Response response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(request.toJson()),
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


 Future <Either<String ,UserLoginResponse>> loginUser(UserLoginRequest userLoginRequest)async{
    const String baseUrl = 'https://route-movie-apis.vercel.app/';
    const String loginEndPoint = 'auth/login';

 Uri url =Uri.parse(baseUrl+loginEndPoint);
 try{
  var reponse=await  http.post(url,headers: {

          'Content-Type': 'application/json',
        },        body: jsonEncode(userLoginRequest.toJson()));

var json=jsonDecode(reponse.body);
UserLoginResponse userResponse=UserLoginResponse.fromJson(json);

if(reponse.statusCode==200||reponse.statusCode==201){
  return right(userResponse);
}else{
  return left(userResponse.message??'');
}}catch(e){
  return left(e.toString());
}

}




}
