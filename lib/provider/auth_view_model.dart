import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:movie/core/resources/routes_manger.dart';
import 'package:movie/repository_concrete/register_repository.dart';

import '../core/dialog/dialog.dart';
import '../data/apis_service/apis_service.dart';
import '../data/models/login/user_login_request.dart';
import '../data/models/register/user_regester_request.dart';

class AuthViewModel extends ChangeNotifier {
  bool isSecure = true;
  bool confirmPassword = true;
  String? dialogMessageRegester;
  String? dialogMessageLogin;
RegisterRepository resgisterRepository;
AuthViewModel({required this.resgisterRepository});
  void clickConfirmPassword() {
    confirmPassword = !confirmPassword;
    notifyListeners();
  }

  void clickPassword() {
    isSecure = !isSecure;
    notifyListeners();
  }

  void signUp(UserRegesterRequest regesterRequest, BuildContext context) async {
    DialogUtils.showLoadingDialog('Loading', context);
    var result = await resgisterRepository.register(regesterRequest);
    DialogUtils.hideDialog(context);
    result.fold((errorMessage) {
      dialogMessageRegester = errorMessage;
      DialogUtils.showDialogMessage(
        context,
        message: dialogMessageRegester!,
        negActionTitle: "try again",
      );
      notifyListeners();
    }, (succseesMessage) {
      dialogMessageRegester = succseesMessage.message;
      DialogUtils.showDialogMessage(
        context,
        message: dialogMessageRegester!,
        posActionTitle: 'oK',
        posAction: () {
          Navigator.pushNamed(context, RoutesManger.signIn);
        },
      );
      notifyListeners();
    });
  }

}
