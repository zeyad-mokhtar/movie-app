import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/core/dialog/dialog.dart';
import 'package:movie/core/resources/routes_manger.dart';
import 'package:movie/data/models/login/user_login_request.dart';
import 'package:movie/domain/use_cases/login_usecase.dart';

import '../../core/app_preferences/app_preferences.dart';

@injectable
class LoginViewModel extends ChangeNotifier {
  bool isSecure = true;
  LoginUseCase loginUseCase;
  String token = '';

  @factoryMethod
  LoginViewModel({required this.loginUseCase});

  void clickPassword() {
    isSecure = !isSecure;
    notifyListeners();
  }

  void signIn(UserLoginRequest loginRequest, BuildContext context) async {
    DialogUtils.showLoadingDialog('loading', context);
    var result = await loginUseCase.invoke(loginRequest);
    DialogUtils.hideDialog(context);
    result.fold((errorMessage) {
      var dialogMessageLogin = errorMessage;
      DialogUtils.showDialogMessage(context,
          message: dialogMessageLogin!, negActionTitle: 'try again');
      notifyListeners();
    }, (succsees) async {
      var dialogMessageLogin = succsees.message;
      token = succsees.token!;
      await loginUseCase.saveToken(token);
      notifyListeners();
      DialogUtils.showDialogMessage(
        context,
        message: dialogMessageLogin!,
        posActionTitle: 'oK',
        posAction: () async {
          await AppPreferences().setAuthShown();

          Navigator.pushReplacementNamed(context, RoutesManger.mainLayOut);
        },
      );
      notifyListeners();
    });
  }
}
