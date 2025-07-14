import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/routes_manger.dart';

import '../../../../../core/resources/assets_manger.dart';
import '../../../../../core/resources/colors_manger.dart';
import '../../../../../data/models/home_tab/movie_data_model.dart';

class MovieItem extends StatelessWidget {
  MovieItem({super.key, this.movieDataModel});

  MovieDataModel? movieDataModel;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
            borderRadius: BorderRadius.circular(20.r),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RoutesManger.moveDetails,
                  arguments: movieDataModel!.id,
                );
              },
              child: Image.network(
                movieDataModel?.largeCoverImage ??
                    'https://mir-s3-cdn-cf.behance.net/project_modules/max_1200/e22ff753131197.596c4c560ae3b.jpg',
                fit: BoxFit.cover,
              ),
            )),
        Positioned(
          top: 10,
          left: 10,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Row(
                children: [
                  Text(
                    (movieDataModel?.rating ?? 0.0).toString(),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  SizedBox(
                    width: 4.w,
                  ),
                  Image.asset(ImagesManger.star)
                ],
              ),
            ),
            color: ColorsManger.dark.withOpacity(0.7),
            shape:
                OutlineInputBorder(borderRadius: BorderRadius.circular(10.r)),
          ),
        )
      ],
    );
  }
}
