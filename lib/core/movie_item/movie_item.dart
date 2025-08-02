import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/routes_manger.dart';

import '../../domain/entity/movie_entity.dart';
import '../resources/assets_manger.dart';
import '../resources/colors_manger.dart';

class MovieItem extends StatelessWidget {
  MovieItem({super.key, required this.movieEntity});

  MovieEntity movieEntity;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              RoutesManger.moveDetails,
              arguments: movieEntity.id,
            );
          },
          child: ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Image.network(
                movieEntity.image,
                fit: BoxFit.cover,
                 width: 200.w,
                height:300.h,
              )),

        ),
        Positioned(
          top: 10,
          left: 10,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Row(
                children: [
                  Text(
                    "${movieEntity.rating}",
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
