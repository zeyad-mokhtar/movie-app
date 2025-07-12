import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/assets_manger.dart';
import 'package:movie/core/resources/colors_manger.dart';
import 'package:movie/core/widget/custom_elvated_button.dart';
import 'package:movie/presentation/main_layout/tabs/home/movie_details/widget/custom_continer.dart';
import 'package:flutter/cupertino.dart';
import 'package:movie/presentation/main_layout/tabs/home/widget/movie_item.dart';

class MovieDetails extends StatelessWidget {
  const MovieDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          child: Stack(
            children: [
              Image.asset(
                ImagesManger.movie1917,
                fit: BoxFit.cover,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      ColorsManger.dark.withOpacity(0.8),
                      ColorsManger.dark.withOpacity(0.6),
                      ColorsManger.dark.withOpacity(1),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.0, 0.6, 1.0],
                  ),
                ),
              ),
            ],
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: ColorsManger.white,
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: REdgeInsets.symmetric(horizontal: 29),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 100.h),
                  Image.asset(ImagesManger.videoPlay),
                  Text(
                    "Doctor Strange in the Multiverse\nof Madness",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    "2022",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  SizedBox(height: 8.h),
                  CustomElvatedButton(
                    colorButton: ColorsManger.red,
                    colorTextButton: ColorsManger.white,
                    title: "Watch",
                    onClick: () {},
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomContiner(
                        number: 5,
                        image: ImagesManger.favourite,
                      ),
                      CustomContiner(
                        number: 5,
                        image: ImagesManger.clock,
                      ),
                      CustomContiner(
                        number: 5,
                        image: ImagesManger.starincontainer,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 16.h,
                  ),
                  Text(
                    "Screen Shots",
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  SizedBox(
                    height: 9.h,
                  ),
                  Image.asset(ImagesManger.screenShots),
                  SizedBox(
                    height: 13.h,
                  ),
                  Image.asset(ImagesManger.screenShots),
                  SizedBox(
                    height: 13.h,
                  ),
                  Image.asset(ImagesManger.screenShots),
                  SizedBox(
                    height: 16.h,
                  ),
                  Text(
                    "Similar",
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  SizedBox(
                    height: 11.h,
                  ),
                  Row(
                    children: [
                      Expanded(child: MovieItem()),
                      SizedBox(
                        width: 20.w,
                      ),
                      Expanded(child: MovieItem()),
                    ],
                  ),
                  SizedBox(
                    height: 16.h,
                  ),
                  Row(
                    children: [
                      Expanded(child: MovieItem()),
                      SizedBox(
                        width: 20.w,
                      ),
                      Expanded(child: MovieItem()),
                    ],
                  ),
                  SizedBox(
                    height: 16.h,
                  ),
                  Text(
                    "Summary",
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
                  Text(
                    "Following the events of Spider-Man No Way Home, Doctor Strange unwittingly casts a forbidden spell that accidentally opens up the multiverse. With help from Wong and Scarlet Witch, Strange confronts various versions of himself as well as teaming up with the young America Chavez while traveling through various realities and working to restore reality as he knows it. Along the way, Strange and his allies realize they must take on a powerful new adversary who seeks to take over the multiverse.—Blazer346",
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.w400,fontSize: 16.sp),
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
