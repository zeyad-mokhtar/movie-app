import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/resources/colors_manger.dart';
import '../../../../../../data/models/movie_details/cast_model.dart';
import 'package:flutter/material.dart';

class ActorsCard extends StatelessWidget {
  final CastModel castModel;

  const ActorsCard({super.key, required this.castModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.only(bottom: 8),
      padding: REdgeInsets.all(11),
      decoration: BoxDecoration(
        color: ColorsManger.grey,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: castModel.image.isNotEmpty
                ? Image.network(
                    castModel.image,
                    // width: 60.w,
                    // height: 60.w,
                    fit: BoxFit.cover,
                  )
                : Icon(Icons.person, size: 60.w),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'name : ${castModel.name}',
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium!
                      .copyWith(fontWeight: FontWeight.w400),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6.h),
                Text(
                  'character : ${castModel.characterName}',
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium!
                      .copyWith(fontWeight: FontWeight.w400),
                  overflow: TextOverflow.ellipsis,
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
