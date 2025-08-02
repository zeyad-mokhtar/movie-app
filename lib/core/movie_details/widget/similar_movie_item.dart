import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/resources/assets_manger.dart';
import '../../../../../../core/resources/colors_manger.dart';
import '../../../../../../core/resources/routes_manger.dart';
import '../../../../../../data/models/movie_suggestions/similar_movie_model.dart';
import '../../../domain/entity/movie_entity.dart';

class SimilarMovieItem extends StatelessWidget {
  final MovieEntity movie;

  const SimilarMovieItem({super.key, required this.movie});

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
                    arguments: movie!.id,
                  );

              },
              child: SizedBox(
                height: 279.h,
                width: 188.w,
                child: Image.network(
                  movie?.image ??
                      'https://mir-s3-cdn-cf.behance.net/project_modules/max_1200/e22ff753131197.596c4c560ae3b.jpg',
                  fit: BoxFit.cover,
                ),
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
                    (movie?.rating ?? 0.0).toString(),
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
