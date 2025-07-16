import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/colors_manger.dart';

class CustomGenres extends StatelessWidget {
  CustomGenres({super.key, required this.genres});

  String genres;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      width: 122,
      margin: REdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: ColorsManger.grey,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(
          child: Text(
        genres,
        style: Theme.of(context)
            .textTheme
            .displayLarge!
            .copyWith(fontWeight: FontWeight.w400, fontSize: 16.sp),
      )),
    );
  }
}
