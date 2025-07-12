
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/colors_manger.dart';
class CustomContiner extends StatelessWidget {
  final double number;
  final String image;

  const CustomContiner({
    super.key,
    required this.number,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120.w,
      height: 47.h,
      decoration: BoxDecoration(
        color: ColorsManger.grey,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            image,
            width: 28.w,
            height: 25.h,
            fit: BoxFit.contain,
          ),
          SizedBox(width: 14.w,),

          Text(
            number.toString(),
            style: Theme.of(context).textTheme.displayLarge,
            ),

        ],
      ),
    );
  }
}
