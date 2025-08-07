import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:movie/movie_app.dart';
import 'package:movie/presentation/view_model/home_view_model.dart';
import 'package:movie/presentation/view_model/login_view_model.dart';
import 'package:movie/presentation/view_model/profile_view_model.dart';
import 'package:provider/provider.dart';

import 'core/app_preferences/app_preferences.dart';
import 'core/di/di.dart';
import 'core/resources/routes_manger.dart';

void main() async {
  configureDependencies();
  WidgetsFlutterBinding.ensureInitialized();


  await ScreenUtil.ensureScreenSize();

  final appPreferences = AppPreferences();
  final onBoardingShown = await appPreferences.isOnBoardingShown();
  final authShown = await appPreferences.isAuthShown();

  String initialRoute;
  if (!onBoardingShown) {
    initialRoute = RoutesManger.onBoarding1;
  } else if (!authShown) {
    initialRoute = RoutesManger.signUp;
  } else {
    initialRoute = RoutesManger.mainLayOut;
  }

  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => getIt<ProfileViewModel>()),
    ChangeNotifierProvider(create: (_) => getIt<HomeViewModel>()),
    ChangeNotifierProvider(create: (context) => getIt<LoginViewModel>())
  ], child: MovieApp(initialRoute: initialRoute,)));
}
