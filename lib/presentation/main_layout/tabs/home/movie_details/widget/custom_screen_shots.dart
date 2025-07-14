import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/presentation/view_model/movie_detils_view_model.dart';
import 'package:provider/provider.dart';

class CustomScreenShots extends StatelessWidget {
  const CustomScreenShots({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MovieDetailsViewModel>(
      builder: (context, viewModel, child) {
        final snapshots = viewModel.movie?.snapshots ?? [];

        if (snapshots.isEmpty) return const SizedBox();

        return Column(
          children: List.generate(
            snapshots.length,
                (index) => Padding(
              padding: EdgeInsets.only(bottom: 13.h),
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: Image.network(snapshots[index])),
            ),
          ),

        );
      },
    );
  }
}