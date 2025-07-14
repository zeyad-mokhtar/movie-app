import 'package:flutter/material.dart';
import 'package:movie/core/resources/colors_manger.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  @override
  Widget build(BuildContext context) {
    return Container(color: ColorsManger.red,);
  }
}
//     // return Stack(
//     //    children: [
//     //      Container(
//     //        child: Stack(
//     //          children: [
//     //            Image.asset(
//     //              ImagesManger.movie1917,
//     //              fit: BoxFit.cover,
//     //            ),
//     //            Container(
//     //              decoration: BoxDecoration(
//     //                gradient: LinearGradient(
//     //                  colors: [
//     //                    ColorsManger.dark.withOpacity(0.8),
//     //                    ColorsManger.dark.withOpacity(0.6),
//     //                    ColorsManger.dark.withOpacity(1),
//     //                  ],
//     //                  begin: Alignment.topCenter,
//     //                  end: Alignment.bottomCenter,
//     //                  stops: [0.0, 0.6, 1.0],
//     //                ),
//     //              ),
//     //            ),
//     //          ],
//     //        ),
//     //      ),
//     //      Scaffold(
//     //        backgroundColor: Colors.transparent,
//     //        appBar: AppBar(
//     //          backgroundColor: Colors.transparent,
//     //          leading: IconButton(
//     //            onPressed: () {
//     //              Navigator.pop(context);
//     //            },
//     //            icon: Icon(
//     //              Icons.arrow_back_ios_new_rounded,
//     //              color: ColorsManger.white,
//     //            ),
//     //          ),
//     //        ),
//     //        body: SingleChildScrollView(
//     //          child: Padding(
//     //            padding: REdgeInsets.symmetric(horizontal: 29),
//     //            child: Consumer<MovieDetailsViewModel>(
//     //              builder: (context, viewModel, child) {
//     //            return Column(
//     //                  crossAxisAlignment: CrossAxisAlignment.stretch,
//     //                  children: [
//     //                    SizedBox(height: 100.h),
//     //                    Image.asset(ImagesManger.videoPlay),
//     //                    Text(
//     //                     viewModel.movie!.title,///title
//     //                      textAlign: TextAlign.center,
//     //                      style: Theme.of(context).textTheme.displayLarge,
//     //                    ),
//     //                    SizedBox(height: 15.h),
//     //                    Text(
//     //                     viewModel.movie!.year.toString(),///year
//     //                      textAlign: TextAlign.center,
//     //                      style: Theme.of(context).textTheme.displayMedium,
//     //                    ),
//     //                    SizedBox(height: 8.h),
//     //                    CustomElvatedButton(
//     //                      colorButton: ColorsManger.red,
//     //                      colorTextButton: ColorsManger.white,
//     //                      title: "Watch",
//     //                      onClick: () {},
//     //                    ),
//     //                    SizedBox(height: 16.h),
//     //                    Row(
//     //                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
//     //                      children: [
//     //                        CustomContiner(
//     //                          number: 5,
//     //                          image: ImagesManger.favourite,
//     //                        ),
//     //                        CustomContiner(
//     //                          number: 5,
//     //                          image: ImagesManger.clock,
//     //                        ),
//     //                        CustomContiner(
//     //                          number: 5,
//     //                          image: ImagesManger.starincontainer,
//     //                        ),
//     //                      ],
//     //                    ),
//     //                    SizedBox(
//     //                      height: 16.h,
//     //                    ),
//     //                    Text(
//     //                      "Screen Shots",
//     //                      style: Theme.of(context).textTheme.displayLarge,
//     //                    ),
//     //                    SizedBox(
//     //                      height: 9.h,
//     //                    ),
//     //                    Image.asset(ImagesManger.screenShots),
//     //                    SizedBox(
//     //                      height: 13.h,
//     //                    ),
//     //                    Image.asset(ImagesManger.screenShots),
//     //                    SizedBox(
//     //                      height: 13.h,
//     //                    ),
//     //                    Image.asset(ImagesManger.screenShots),
//     //                    SizedBox(
//     //                      height: 16.h,
//     //                    ),
//     //                    Text(
//     //                      "Similar",
//     //                      style: Theme.of(context).textTheme.displayLarge,
//     //                    ),
//     //                    SizedBox(
//     //                      height: 11.h,
//     //                    ),
//     //                    Row(
//     //                      children: [
//     //                        Expanded(child: MovieItem()),
//     //                        SizedBox(
//     //                          width: 20.w,
//     //                        ),
//     //                        Expanded(child: MovieItem()),
//     //                      ],
//     //                    ),
//     //                    SizedBox(
//     //                      height: 16.h,
//     //                    ),
//     //                    Row(
//     //                      children: [
//     //                        Expanded(child: MovieItem()),
//     //                        SizedBox(
//     //                          width: 20.w,
//     //                        ),
//     //                        Expanded(child: MovieItem()),
//     //                      ],
//     //                    ),
//     //                    SizedBox(
//     //                      height: 16.h,
//     //                    ),
//     //                    Text(
//     //                      "Summary",
//     //                      style: Theme.of(context).textTheme.displayLarge,
//     //                    ),
//     //                    SizedBox(
//     //                      height: 8.h,
//     //                    ),
//     //                    Text(
//     //                      "Following the events of Spider-Man No Way Home, Doctor Strange unwittingly casts a forbidden spell that accidentally opens up the multiverse. With help from Wong and Scarlet Witch, Strange confronts various versions of himself as well as teaming up with the young America Chavez while traveling through various realities and working to restore reality as he knows it. Along the way, Strange and his allies realize they must take on a powerful new adversary who seeks to take over the multiverse.—Blazer346",
//     //                      style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.w400,fontSize: 16.sp),
//     //                    )
//     //                  ],
//     //                );
//     //              },
//     //
//     //            ),
//     //          ),
//     //        ),
//     //      ),
//     //    ],
//     //  );
//   }
// }
// class MovieDetails extends StatefulWidget {
//   MovieDetails({super.key});
//
//   @override
//   State<MovieDetails> createState() => _MovieDetailsState();
// }
//
// class _MovieDetailsState extends State<MovieDetails> {
//   late MovieDetailsViewModel movieDetailsViewModel;
//   int? movieId;
//
//   @override
//   void initState() {
//     super.initState();
//     movieDetailsViewModel = MovieDetailsViewModel();
//   }
//
//   @override
//   void didChangeDependencies() {
//     final args = ModalRoute.of(context)?.settings.arguments;
//     if (args is int) {
//       movieId = args;
//       movieDetailsViewModel.loadMovieDetails(movieId!);
//     }
//
//     super.didChangeDependencies();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider.value(
//       value: movieDetailsViewModel,
//       child: Stack(
//         children: [
//           // الخلفية
//           Container(
//             child: Stack(
//               children: [
//                 Image.asset(ImagesManger.movie1917, fit: BoxFit.cover),
//                 Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         ColorsManger.dark.withOpacity(0.8),
//                         ColorsManger.dark.withOpacity(0.6),
//                         ColorsManger.dark.withOpacity(1),
//                       ],
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // المحتوى
//           Scaffold(
//             backgroundColor: Colors.transparent,
//             appBar: AppBar(
//               backgroundColor: Colors.transparent,
//               leading: IconButton(
//                 onPressed: () => Navigator.pop(context),
//                 icon: Icon(Icons.arrow_back_ios_new_rounded, color: ColorsManger.white),
//               ),
//             ),
//             body: SingleChildScrollView(
//               child: Padding(
//                 padding: REdgeInsets.symmetric(horizontal: 29),
//                 child: Consumer<MovieDetailsViewModel>(
//                   builder: (context, vm, child) {
//                     if (vm.movie == null) {
//                       return const Center(child: CircularProgressIndicator());
//                     }
//
//                     return Column(
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         SizedBox(height: 100.h),
//                         Image.asset(ImagesManger.videoPlay),
//                         Text(
//                           vm.movie!.title,
//                           textAlign: TextAlign.center,
//                           style: Theme.of(context).textTheme.displayLarge,
//                         ),
//                         SizedBox(height: 15.h),
//                         Text(
//                           vm.movie!.year.toString(),
//                           textAlign: TextAlign.center,
//                           style: Theme.of(context).textTheme.displayMedium,
//                         ),
//                         // باقي العناصر هنا...
//                         SizedBox(height: 16.h),
//                         Text("Summary", style: Theme.of(context).textTheme.displayLarge),
//                         SizedBox(height: 8.h),
//                         Text(
//                           vm.movie!.description ?? "No summary available.",
//                           style: Theme.of(context).textTheme.displayLarge!.copyWith(
//                             fontWeight: FontWeight.w400,
//                             fontSize: 16.sp,
//                           ),
//                         )
//                       ],
//                     );
//                   },
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   })
// }
