import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/data/apis_service/apis_service.dart';

import 'package:movie/movie_app.dart';
import 'package:movie/presentation/view_model/home_view_model.dart';
import 'package:provider/provider.dart';

import 'data/repository_impl/home_repository_impl.dart';
import 'data/source_data_impl/home_data_source_api_impl.dart';
import 'domain/use_cases/home_usecase.dart';

void main() async {
  await ScreenUtil.ensureScreenSize();

  runApp(ChangeNotifierProvider<HomeViewModel>(
      create: (_) => HomeViewModel(
          homeTabUseCase: HomeTabUseCase(
              homeTabRepository: HomeTabRepositoryImpl(
                  homeTabDataSource:
                      HomeTabDataSourceApiImpl(apisService: ApisService())))),
      child: MovieApp()));
}
