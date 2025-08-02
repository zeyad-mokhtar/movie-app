import 'package:flutter/material.dart';
import 'package:movie/presentation/main_layout/tabs/profile/update_profile/update_profile.dart';
import 'package:movie/presentation/on_boarding/on_boarding1.dart';
import 'package:movie/presentation/on_boarding/on_boarding2.dart';
import 'package:movie/presentation/on_boarding/on_boarding3.dart';
import 'package:movie/presentation/on_boarding/on_boarding6.dart';

import '../../presentation/authentication/rest_oassword/rest_password.dart';
import '../../presentation/authentication/sign_in/signin.dart';
import '../../presentation/authentication/sign_up/signup.dart';
import '../../presentation/main_layout/main_layout.dart';
import '../../presentation/on_boarding/on_boarding4.dart';
import '../../presentation/on_boarding/on_boarding5.dart';
import '../movie_details/movie_details.dart';

class RoutesManger {
  static String onBoarding1 = '/onBoarding1';
  static String onBoarding2 = '/onBoarding2';
  static String onBoarding3 = '/onBoarding3';
  static String onBoarding4 = '/onBoarding4';
  static String onBoarding5 = '/onBoarding5';
  static String onBoarding6 = '/onBoarding6';
  static String signIn = '/signIn';
  static String signUp = '/signUp';
  static String resrtPassword = '/resrtPassword';
  static String mainLayOut = '/mainLayOur';
  static String moveDetails = '/moveDetails';
  static String updateProfile = '/updateProfile';
  static Map<String, WidgetBuilder> routes = {
    onBoarding1: (_) => OnBoarding1(),
    onBoarding2: (_) => OnBoarding2(),
    onBoarding3: (_) => OnBoarding3(),
    onBoarding4: (_) => OnBoarding4(),
    onBoarding5: (_) => OnBoarding5(),
    onBoarding6: (_) => OnBoarding6(),
    signIn: (_) => SignIn(),
    signUp: (_) => SignUp(),
    resrtPassword: (_) => RestPassWard(),
    mainLayOut: (_) => MainLayout(),
    moveDetails: (_) => MovieDetails(),
    updateProfile
        : (_) => UpdateProfile(),
  };
}
