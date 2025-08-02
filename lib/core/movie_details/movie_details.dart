import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/di/di.dart';
import 'package:movie/core/movie_details/widget/actors_card.dart';
import 'package:movie/core/movie_details/widget/custom_continer.dart';
import 'package:movie/core/movie_details/widget/custom_genres.dart';
import 'package:movie/core/movie_details/widget/custom_screen_shots.dart';
import 'package:movie/core/movie_details/widget/similar_movie_item.dart';
import 'package:movie/core/resources/assets_manger.dart';
import 'package:movie/core/resources/colors_manger.dart';
import 'package:movie/core/widget/custom_elvated_button.dart';
import 'package:movie/presentation/view_model/movie_detils_view_model.dart';
import 'package:provider/provider.dart';
import '../../data/models/favourite_model/favourite_movie_model.dart';
import '../../data/source_data_impl/login_shared_prefs_local_datasource.dart';
import '../../presentation/view_model/profile_view_model.dart';

class MovieDetails extends StatefulWidget {
  const MovieDetails({super.key});

  @override
  State<MovieDetails> createState() => _MovieDetailsState();
}

class _MovieDetailsState extends State<MovieDetails> {
  late MovieDetailsViewModel movieDetailsViewModel;
  bool isFav = false;
  int? movieId;
  bool _showLoading = true;
  final LoginSharedPrefsLocalDatasource _local =
      LoginSharedPrefsLocalDatasource();
  String token = '';

  Future<void> _getToken() async {
    var result = await _local.getToken();
    setState(() {
      token = result;
    });
  }

  @override
  void initState() {
    super.initState();

    movieDetailsViewModel = getIt<MovieDetailsViewModel>();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _getToken();
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is int) {
        movieId = args;
        await _loadMovieData(movieId!);
      }

      setState(() {
        _showLoading = false;
      });
    });
  }

  Future<void> _loadMovieData(int movieId) async {
    await movieDetailsViewModel.loadMovieDetails(movieId);
    movieDetailsViewModel.loadMovieSuggestions(movieId);
    final fav = await movieDetailsViewModel.movieIsFavourite(
      token,
      movieId.toString(),
    );
    setState(() {
      isFav = fav;
    });
    final profileViewModel = context.read<ProfileViewModel>();

    await profileViewModel.addMovieToHistory(
        id: movieDetailsViewModel.movie!.id,
        title: movieDetailsViewModel.movie!.title,
        rating: movieDetailsViewModel.movie!.rating,
        image: movieDetailsViewModel.movie!.coverImage);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: movieDetailsViewModel,
      child: Consumer<MovieDetailsViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading || _showLoading) {
            return Center(
              child: CircularProgressIndicator(color: ColorsManger.white),
            );
          }

          return Stack(
            children: [
              Image.network(
                viewModel.movie!.coverImage,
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
              Scaffold(
                backgroundColor: Colors.transparent,
                appBar: AppBar(
                  backgroundColor: Colors.transparent,
                  leading: IconButton(
                    onPressed: () => Navigator.pop(context, true),
                    icon: Icon(Icons.arrow_back_ios_new_rounded,
                        color: ColorsManger.white),
                  ),
                  actions: [
                    IconButton(
                      onPressed: () async {
                        if (isFav) {
                          await viewModel.deleteMovie(
                              token, viewModel.movie!.id.toString());
                        } else {
                          await viewModel.addMovie(
                            token,
                            FavouriteMovieModel(
                              movieId: viewModel.movie!.id.toString(),
                              name: viewModel.movie!.title,
                              rating: viewModel.movie!.rating,
                              imageUrl: viewModel.movie!.coverImage,
                              year: viewModel.movie!.year.toString(),
                            ),
                          );
                        }
                        setState(() {
                          isFav = !isFav;
                        });
                      },
                      icon: isFav
                          ? Icon(Icons.bookmark_outlined,
                              color: ColorsManger.white)
                          : Icon(
                              Icons.bookmark_border,
                              color: ColorsManger.white,
                            ),
                    ),
                  ],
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
                                  movie: viewModel.movieSimilarList[index],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 11.h),
                        Text(
                          "description",
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        SizedBox(height: 11.h),
                        Text(
                          viewModel.movie!.description.isNotEmpty
                              ? viewModel.movie!.description
                              : "not available",
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(
                                  color: ColorsManger.white, fontSize: 20.sp),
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
                              castModel: viewModel.movie!.cast[index],
                            ),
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
