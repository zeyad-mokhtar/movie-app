
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/routes_manger.dart';
import 'package:movie/domain/entity/hometab_entity.dart';

import '../resources/assets_manger.dart';
import '../resources/colors_manger.dart';

class MovieItem extends StatelessWidget {
  MovieItem({super.key, required this.homeTabEntity});

HomeTabEntity homeTabEntity;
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
                  arguments: homeTabEntity.id,
                );
              },
              child: Image.network(
                homeTabEntity.image ,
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
                  "${homeTabEntity.rating}",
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
