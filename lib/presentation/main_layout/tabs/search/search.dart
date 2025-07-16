import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/assets_manger.dart';
import 'package:movie/core/resources/colors_manger.dart';
import 'package:movie/core/widget/custom_text_form_filed.dart';
import 'package:movie/data/apis_service/apis_service.dart';
import 'package:movie/data/repository_impl/search_repository_impl.dart';
import 'package:movie/data/source_data_impl/search_data_source_api_impl.dart';
import 'package:movie/domain/use_cases/search_usecase.dart';
import 'package:movie/core/movie_item/movie_item.dart';
import 'package:movie/presentation/view_model/home_view_model.dart';
import 'package:movie/presentation/view_model/search_view_model.dart';
import 'package:provider/provider.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  late SearchViewModel searchViewModel;
  late TextEditingController searchController;

  @override
  void initState() {
    searchController = TextEditingController();
    searchViewModel = SearchViewModel(searchUseCase: SearchUseCase(
        searchRepository: SearchRepositoryImpl(
            searchDataSource: SearchDataSourceApiImpl(
                apisService: ApisService()))));
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16),
        child: ChangeNotifierProvider.value(
            value: searchViewModel,
            child: Column(
              children: [
                CustomTextFormFiled(
                  onChange: (value) {
                    searchViewModel.search(value);
                  },
                  controller: searchController,
                  title: "search",
                  preffixIcon: Icons.search_outlined,
                ),
                Expanded(
                  child: Consumer<SearchViewModel>(
                    builder: (context, search, _) {
                      if (search.isLoading) {
                        return Center(
                            child: CircularProgressIndicator(
                              color: ColorsManger.white,
                            ));
                      } else if (search.messageError.isNotEmpty&&search.movie.isEmpty) {
                        return Center(
                          child: Text(
                            search.messageError,
                            style: TextStyle(
                                color: ColorsManger.white, fontSize: 16.sp),
                          ),
                        );
                      } else if (search.movie.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(height: 100.h),
                              Image.asset(ImagesManger.searchLogo),
                              SizedBox(height: 12.h),
                            ],
                          ),
                        );
                      } else {
                        return GridView.builder(
                          itemCount: search.movie.length,
                          gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 15.h,
                            crossAxisSpacing: 10.w,
                            childAspectRatio: 0.75,
                          ),
                          itemBuilder: (context, index) {
                            return MovieItem(
                                homeTabEntity: search.movie[index]);
                          },
                        );
                      }
                    },
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
