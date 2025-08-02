import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:movie/movie_app.dart';
import 'package:movie/presentation/view_model/home_view_model.dart';
import 'package:movie/presentation/view_model/login_view_model.dart';
import 'package:movie/presentation/view_model/profile_view_model.dart';
import 'package:provider/provider.dart';

import 'core/di/di.dart';

void main() async {
  configureDependencies();


  await ScreenUtil.ensureScreenSize();
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => getIt<ProfileViewModel>()),
    ChangeNotifierProvider(create: (_) => getIt<HomeViewModel>()),
    ChangeNotifierProvider(create: (context) => getIt<LoginViewModel>())
  ], child: MovieApp()));
}
