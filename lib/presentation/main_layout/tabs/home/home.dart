import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/presentation/main_layout/tabs/home/widget/movie_item.dart';
import 'package:movie/presentation/view_model/home_view_model.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/assets_manger.dart';
import '../../../../core/resources/colors_manger.dart';
import '../../../../data/models/Movies.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool toogle = true;
  int selectIndex = 0;
  late HomeViewModel homeViewModel;
  String currentMovieCategory = 'Action';
  List<String> genresOfMovies = [
    "Action",
    "Adventure",
    "Animation",
    "Biography",
    "Comedy",
    "Crime",
    "Documentary",
    "Drama",
    "Family",
    "Fantasy",
    "History",
    "Horror",
    "Music",
    "Musical",
    "Mystery",
    "Romance",
    "Sci-Fi",
    "Sport",
    "Thriller",
    "War",
    "Western",
  ];

  @override
  void initState() {
    homeViewModel = Provider.of<HomeViewModel>(context, listen: false);
    // homeViewModel=HomeViewModel();
    homeViewModel.getMovies();
    homeViewModel.getMovieDependOnGenre(
        genre: genresOfMovies[homeViewModel.categoryIndex]);
    currentMovieCategory = genresOfMovies[homeViewModel.categoryIndex];
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    homeViewModel.increment();
    // homeViewModel.movieDependOnGenre.clear();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Consumer<HomeViewModel>(
          builder: (context, viewModel, child) => Column(
            children: [
              SizedBox(
                height: 500.h,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.network(
                        homeViewModel.movie.isNotEmpty
                            ? homeViewModel
                                    .movie[selectIndex].largeCoverImage ??
                                ''
                            : "https://tse4.mm.bing.net/th/id/OIP.VgrCo7BBdIs0PVMbuxToBwHaKe?rs=1&pid=ImgDetMain&o=7&rm=3",
                        fit: BoxFit.fill,
                      ),
                    ),
                    Positioned.fill(
                      child: Container(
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
                    ),
                    Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Image.asset(
                            ImagesManger.availableNow,
                            height: 80.h,
                          ),
                          SizedBox(height: 20.h),
                          SizedBox(
                              height: 300.h,
                              child: viewModel.isLoading
                                  ? Center(
                                      child: CircularProgressIndicator(
                                      color: ColorsManger.white,
                                    ))
                                  : CarouselSlider(
                                      options: CarouselOptions(
                                        onPageChanged: (index, reason) {
                                          setState(() {
                                            selectIndex = index;
                                          });
                                        },
                                        height: double.infinity,
                                        enlargeCenterPage: true,
                                        viewportFraction: 0.62,
                                        aspectRatio: 1,
                                      ),
                                      items: homeViewModel.movie
                                          .map(
                                            (movie) => MovieItem(
                                              movieDataModel: movie,
                                            ),
                                          )
                                          .toList())),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Image.asset(
                ImagesManger.watchNow,
                height: 80.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  children: [
                    Text(
                      currentMovieCategory,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          toogle = !toogle;
                        });
                      },
                      child: Text(
                        toogle ? 'see More  ->' : 'see Less',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 16.sp),
                      ),
                    ),
                  ],
                ),
              ),
              toogle
                  ? SizedBox(
                      height: 250.h,
                      child: viewModel.isLoadingDependOnGenre
                          ? Padding(
                              padding: REdgeInsets.all(60.0),
                              child: SizedBox(
                                width: 25.w,
                                height: 15.h,
                                child: CircularProgressIndicator(
                                  color: ColorsManger.white,
                                ),
                              ),
                            )
                          : ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: viewModel.movieDependOnGenre.length,
                              itemBuilder: (context, index) => Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                                child: MovieItem(
                                  movieDataModel:
                                      viewModel.movieDependOnGenre[index],
                                ),
                              ),
                            ),
                    )
                  : GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: viewModel.movieDependOnGenre.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return MovieItem(
                          movieDataModel: viewModel.movieDependOnGenre[index],
                        );
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
