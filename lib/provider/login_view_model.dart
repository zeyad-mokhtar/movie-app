import 'package:flutter/material.dart';
import 'package:movie/apis_service/apis_service.dart';
import 'package:movie/core/dialog/dialog.dart';
import 'package:movie/core/resources/routes_manger.dart';
import 'package:movie/data/models/login/user_login_request.dart';
import 'package:movie/repository_concrete/login_repository.dart';

class LoginViewModel extends ChangeNotifier {
  bool isSecure = true;
  LoginRepository loginRepository;

  LoginViewModel({required this.loginRepository});

  void clickPassword() {
    isSecure = !isSecure;
    notifyListeners();
  }

  void signIn(UserLoginRequest loginRequest, BuildContext context) async {
    DialogUtils.showLoadingDialog('loading', context);
    var result = await loginRepository.login(loginRequest);
    DialogUtils.hideDialog(context);
    result.fold((errorMessage) {
      var dialogMessageLogin = errorMessage;
      DialogUtils.showDialogMessage(context,
          message: dialogMessageLogin!, negActionTitle: 'try again');
      notifyListeners();
    }, (succsees) {
      var dialogMessageLogin = succsees.message;

      DialogUtils.showDialogMessage(
        context,
        message: dialogMessageLogin!,
        posActionTitle: 'oK',
        posAction: () {
          Navigator.pushReplacementNamed(context, RoutesManger.mainLayOut);
        },
      );
      notifyListeners();
    });
  }
}
