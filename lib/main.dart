import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/movie_app.dart';
import 'package:movie/presentation/view_model/home_view_model.dart';
import 'package:provider/provider.dart';

void main()async {
  await ScreenUtil.ensureScreenSize();

  runApp( ChangeNotifierProvider<HomeViewModel>(
      create: (_) => HomeViewModel(),
      child: MovieApp()));
}