import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/assets_manger.dart';
import 'package:movie/core/resources/colors_manger.dart';
import 'package:movie/core/widget/custom_elvated_button.dart';
import 'package:movie/presentation/main_layout/tabs/home/movie_details/widget/actors_card.dart';
import 'package:movie/presentation/main_layout/tabs/home/movie_details/widget/custom_continer.dart';
import 'package:flutter/cupertino.dart';
import 'package:movie/presentation/main_layout/tabs/home/movie_details/widget/custom_genres.dart';
import 'package:movie/presentation/main_layout/tabs/home/movie_details/widget/custom_screen_shots.dart';
import 'package:movie/presentation/main_layout/tabs/home/movie_details/widget/similar_movie_item.dart';
import 'package:movie/presentation/main_layout/tabs/home/widget/movie_item.dart';
import 'package:movie/presentation/view_model/movie_detils_view_model.dart';
import 'package:provider/provider.dart';

class MovieDetails extends StatefulWidget {
  MovieDetails({super.key});

  @override
  State<MovieDetails> createState() => _MovieDetailsState();
}

class _MovieDetailsState extends State<MovieDetails> {
  late MovieDetailsViewModel movieDetailsViewModel;
  int? movieId;

  @override
  void initState() {
    super.initState();
    movieDetailsViewModel = MovieDetailsViewModel();
  }

  @override
  void didChangeDependencies() {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is int) {
      movieId = args;
      movieDetailsViewModel.loadMovieDetails(movieId!);
      movieDetailsViewModel.loadMovieSuggestions(movieId!);
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: movieDetailsViewModel,
      child: Consumer<MovieDetailsViewModel>(

        builder: (context, viewModel, child) {

          if (viewModel.isLoading) {
            return Scaffold(
              backgroundColor: ColorsManger.dark,
              body: Center(
                child: CircularProgressIndicator(color: ColorsManger.white),
              ),
            );
          }

          return Stack(
            children: [
              Stack(
                children: [
                  Image.network(
                    viewModel.movie!.backgroundImage,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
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
              // الواجهة الأمامية
              Scaffold(
                backgroundColor: Colors.transparent,
                appBar: AppBar(
                  backgroundColor: Colors.transparent,
                  leading: IconButton(
                    onPressed: () => Navigator.pop(context),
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
                          viewModel.movie!.title,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        SizedBox(height: 15.h),
                        Text(
                          viewModel.movie!.year.toString(),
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
                              number: viewModel.movie!.likeCount.toDouble(),
                              image: ImagesManger.favourite,
                            ),
                            CustomContiner(
                              number: viewModel.movie!.runtime.toDouble(),
                              image: ImagesManger.clock,
                            ),
                            CustomContiner(
                              number: viewModel.movie!.rating,
                              image: ImagesManger.starincontainer,
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          "Screen Shots",
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        SizedBox(height: 9.h),
                        CustomScreenShots(),
                        Text(
                          "Similar",
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        SizedBox(height: 11.h),
                        Wrap(
                          spacing: 10.w,
                          runSpacing: 13.h,
                          children: List.generate(
                            viewModel.movieSimilarList.length,
                            (index) => SizedBox(
                              width: (MediaQuery.of(context).size.width -
                                      29.w * 2 -
                                      10.w) /
                                  2,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16.r),
                                child: SimilarMovieItem(
                                    movie: viewModel.movieSimilarList[index]),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 14.h),
                        Text(
                          "Cast",
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        SizedBox(height: 3.h),
                        Column(
                          children: List.generate(
                            viewModel.movie!.cast.length,
                            (index) => ActorsCard(
                                castModel: viewModel.movie!.cast[index]),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          "Genres",
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        SizedBox(height: 10.h),
                        Wrap(
                          spacing: 10.w,
                          runSpacing: 10.h,
                          children: viewModel.movie!.genres.map((genre) {
                            return SizedBox(
                              width: (MediaQuery.of(context).size.width -
                                      29.w * 2 -
                                      20.w) /
                                  3,
                              child: CustomGenres(genres: genre),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
