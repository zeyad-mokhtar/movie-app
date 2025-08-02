import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:movie/core/resources/assets_manger.dart';
import 'package:movie/core/resources/routes_manger.dart';
import 'package:movie/presentation/on_boarding/widget/custom_buttom_sheet.dart';
import 'package:provider/provider.dart';

import '../../data/apis_service/apis_service.dart';
import '../../data/repository_impl/login_repository.dart';
import '../../data/source_data_impl/login_shared_prefs_local_datasource.dart';
import '../../data/source_data_impl/login_source_data_api.dart';
import '../../domain/use_cases/login_usecase.dart';
import '../view_model/login_view_model.dart';

// class OnBoarding6 extends StatefulWidget {
//   @override
//   State<OnBoarding6> createState() => _OnBoarding6State();
// }
//
// class _OnBoarding6State extends State<OnBoarding6> {
//   late LoginSharedPrefsLocalDatasource loginSharedPrefsLocalDatasource;
//   late LoginViewModel loginViewModel;
//   String token = '';
//
//   @override
//   void didChangeDependencies() {
//     // TODO: implement didChangeDependencies
//     super.didChangeDependencies();
//     loginViewModel = Provider.of<LoginViewModel>(context);
//   }
//
//   @override
//   void initState() {
//     _getToken();
//
//     // TODO: implement initState
//     super.initState();
//   }
//
//   Future<void> _getToken() async {
//     loginSharedPrefsLocalDatasource = LoginSharedPrefsLocalDatasource();
//     var result = await loginSharedPrefsLocalDatasource.getToken();
//     setState(() {
//       token = result;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           SizedBox.expand(
//             child: Image.asset(ImagesManger.movie1917, fit: BoxFit.cover),
//           ),
//           Container(
//             decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     stops: [
//                   0.0,
//                   1.0
//                 ],
//                     colors: [
//                   Color(0xff2A2C30).withOpacity(0.0),
//                   Color(0xff2A2C30).withOpacity(1.0)
//                 ])),
//           ),
//           Positioned(
//             bottom: 0,
//             child: CustomButtomSheet(
//               title: 'Start Watching Now',
//               onClickFristButton: () {
//                 // token == loginViewModel.token
//                 if (token.isEmpty) {
//                   Navigator.pushNamed(context, RoutesManger.signIn);
//                 } else {
//                   Navigator.pushNamed(context, RoutesManger.mainLayOut);
//                   log("Token: $token");
//                 }
//               },
//               titleInFristButton: 'Finish',
//               titleInSecoundButton: 'Back',
//               onClickSecoundButton: () {
//                 Navigator.pop(context);
//               },
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
class OnBoarding6 extends StatefulWidget {
  @override
  State<OnBoarding6> createState() => _OnBoarding6State();
}

class _OnBoarding6State extends State<OnBoarding6> {
  final LoginSharedPrefsLocalDatasource _local = LoginSharedPrefsLocalDatasource();
  String token = '';

  @override
  void initState() {
    super.initState();
    _getToken();
  }

  Future<void> _getToken() async {
    var result = await _local.getToken();
    setState(() {
      token = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset(ImagesManger.movie1917, fit: BoxFit.cover),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 1.0],
                colors: [
                  Color(0xff2A2C30).withOpacity(0.0),
                  Color(0xff2A2C30).withOpacity(1.0),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: CustomButtomSheet(
              title: 'Start Watching Now',
              titleInFristButton: 'Finish',
              titleInSecoundButton: 'Back',
              onClickFristButton: () {
                if (token.isEmpty) {
                  Navigator.pushNamed(context, RoutesManger.signIn);
                } else {
                  Navigator.pushNamed(context, RoutesManger.mainLayOut);
                }
                // log("Token: $token");
              },
              onClickSecoundButton: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
