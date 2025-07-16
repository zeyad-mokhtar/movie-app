import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/colors_manger.dart';
import 'package:movie/data/apis_service/apis_service.dart';
import 'package:movie/data/repository_impl/browse_repository_impl.dart';
import 'package:movie/data/source_data_impl/browse_data_surce_api_impl.dart';
import 'package:movie/domain/use_cases/browse_usecase.dart';
import 'package:movie/presentation/main_layout/tabs/browse/widget/custmise_tab_bar.dart';
import 'package:movie/core/movie_item/movie_item.dart';
import 'package:movie/presentation/view_model/browse_view_model.dart';
import 'package:provider/provider.dart';

class Browse extends StatefulWidget {
  const Browse({super.key});

  @override
  State<Browse> createState() => _CustomTabBarDemoState();
}

class _CustomTabBarDemoState extends State<Browse>
    with SingleTickerProviderStateMixin {
  final List<String> genres = [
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

  late TabController tabController;
  late BrowseViewModel browseViewModel;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: genres.length, vsync: this);
    tabController.addListener(() {
      setState(() {}); // علشان يحدث الـ UI
    });
    browseViewModel = BrowseViewModel(
        browseUseCase: BrowseUseCase(
            browseRepository: BrowseRepositoryImpl(
                browseDataSource:
                    BrowseDataSourceApiImpl(apisService: ApisService()))));
    browseViewModel.loadMovieByGenre(genres[0]);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ChangeNotifierProvider.value(
        value: browseViewModel,
        child: Column(
          children: [
            SizedBox(height: 20),
            SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: REdgeInsets.symmetric(horizontal: 16),
                itemCount: genres.length,
                separatorBuilder: (_, __) => SizedBox(width: 8.w),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      tabController.animateTo(index);
                      browseViewModel.loadMovieByGenre(genres[index]);
                    },
                    child: CustmiseTabBar(
                      title: genres[index],
                      isSelected: tabController.index == index,
                      isSelectedBackGroundColor: tabController.index == index,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 24),
            Expanded(
              child: Consumer<BrowseViewModel>(
                builder: (context, viewModel, child) {
                  if (viewModel.isLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: ColorsManger.white,
                      ),
                    );
                  } else if (viewModel.errorMessage.isNotEmpty) {
                    return Center(
                      child: Text(
                        viewModel.errorMessage,
                        style: TextStyle(color: ColorsManger.white),
                      ),
                    );
                  } else {
                    return GridView.builder(
                      scrollDirection: Axis.vertical,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      itemCount: viewModel.listMovieOfGenre.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        childAspectRatio: 0.7,
                      ),
                      itemBuilder: (context, index) {
                        return MovieItem(
                          homeTabEntity: viewModel.listMovieOfGenre[index],
                        );
                      },
                    );
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
