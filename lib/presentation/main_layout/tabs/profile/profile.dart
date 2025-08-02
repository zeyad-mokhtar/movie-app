import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/movie_item/movie_item.dart';
import 'package:movie/core/resources/assets_manger.dart';
import 'package:movie/core/resources/colors_manger.dart';
import 'package:movie/core/resources/routes_manger.dart';
import 'package:movie/core/widget/custom_elvated_button.dart';
import 'package:movie/domain/entity/movie_entity.dart';
import 'package:movie/presentation/view_model/profile_view_model.dart';
import 'package:provider/provider.dart';

import '../../../../data/source_data_impl/login_shared_prefs_local_datasource.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final LoginSharedPrefsLocalDatasource _local =
      LoginSharedPrefsLocalDatasource();
  String token = '';

  @override
  void initState() {
    super.initState();

    _getTokenAndLoadData();
  }

  Future<void> _getTokenAndLoadData() async {
    final profileViewModel = context.read<ProfileViewModel>();
    final result = await _local.getToken();
    token = result;
    profileViewModel.loadProfile(token);
    profileViewModel.loadAllFavouriteMovies(token);
    profileViewModel.getMovieHistory();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProfileViewModel>();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
          backgroundColor: ColorsManger.dark,
          body: viewModel.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: ColorsManger.white))
              : Column(
                  children: [
                    Container(
                      height: 340.h,
                      padding: REdgeInsets.symmetric(horizontal: 16),
                      color: ColorsManger.grey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 38.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                viewModel.profile?.name ?? '',
                                style: Theme.of(context)
                                    .textTheme
                                    .displayMedium!
                                    .copyWith(fontWeight: FontWeight.w700),
                              ),
                              Column(
                                children: [
                                  Text(
                                    "${viewModel.listOfAllFavMovies.length}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayLarge!
                                        .copyWith(
                                            fontSize: 36.sp,
                                            fontWeight: FontWeight.w700),
                                  ),
                                  SizedBox(height: 20.h),
                                  Text(
                                    "Wish List",
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayLarge!
                                        .copyWith(fontWeight: FontWeight.w700),
                                  )
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    "${viewModel.movieHistory.length}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayLarge!
                                        .copyWith(
                                            fontSize: 36.sp,
                                            fontWeight: FontWeight.w700),
                                  ),
                                  SizedBox(height: 20.h),
                                  Text(
                                    "History",
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayLarge!
                                        .copyWith(fontWeight: FontWeight.w700),
                                  )
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 38.h),
                          Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: CustomElvatedButton(
                                  title: "Edit Profile",
                                  onClick: () {
                                    Navigator.pushNamed(
                                        context, RoutesManger.updateProfile);
                                  },
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: CustomElvatedButton(
                                  image: SvgManger.exit,
                                  onClick: () {
                                    Navigator.pushNamed(
                                        context, RoutesManger.signIn);
                                  },
                                  colorButton: ColorsManger.red,
                                ),
                              )
                            ],
                          ),
                          TabBar(
                            indicatorColor: ColorsManger.yellow,
                            labelColor: ColorsManger.yellow,
                            unselectedLabelColor: Colors.white,
                            dividerColor: Colors.transparent,
                            tabs: const [
                              Tab(icon: Icon(Icons.list), text: 'Watch List'),
                              Tab(icon: Icon(Icons.history), text: 'History'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          Padding(
                            padding: REdgeInsets.all(12.0),
                            child: viewModel.listOfAllFavMovies.isEmpty
                                ? Center(
                                    child: Image.asset(
                                      ImagesManger.searchLogo,
                                      width: 150.w,
                                      height: 150.h,
                                    ),
                                  )
                                : GridView.builder(
                                    itemCount:
                                        viewModel.listOfAllFavMovies.length,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                      crossAxisSpacing: 8,
                                      mainAxisSpacing: 8,
                                      childAspectRatio: 0.7,
                                    ),
                                    itemBuilder: (context, index) {
                                      final movie =
                                          viewModel.listOfAllFavMovies[index];
                                      return MovieItem(
                                        movieEntity: movie,
                                      );
                                    },
                                  ),
                          ),
                          Padding(
                            padding: REdgeInsets.all(12.0),
                            child: GridView.builder(
                              itemCount: viewModel.movieHistory.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                childAspectRatio: 0.7,
                              ),
                              itemBuilder: (context, index) {
                                return MovieItem(
                                  movieEntity: MovieEntity(
                                    id: viewModel.movieHistory[index]['id'] ??
                                        0,
                                    image: viewModel.movieHistory[index]
                                            ['image'] ??
                                        '',
                                    rating: (viewModel.movieHistory[index]
                                                ['rating'] as num?)
                                            ?.toDouble() ??
                                        0.0,
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
    );
  }
}
