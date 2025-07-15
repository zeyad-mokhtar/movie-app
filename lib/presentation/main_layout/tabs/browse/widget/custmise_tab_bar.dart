import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/colors_manger.dart';
class CustmiseTabBar extends StatelessWidget {
  const CustmiseTabBar({
    super.key,
    required this.isSelectedBackGroundColor,
    required this.title,
    required this.isSelected,
  });

  final bool isSelectedBackGroundColor;
  final String title;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isSelectedBackGroundColor
            ? ColorsManger.yellow
            : ColorsManger.dark,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ColorsManger.yellow, width: 2.w),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isSelected ? ColorsManger.dark : ColorsManger.yellow,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
