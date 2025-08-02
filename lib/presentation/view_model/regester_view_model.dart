import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/core/resources/routes_manger.dart';
import 'package:movie/domain/use_cases/rgeister_usecase.dart';

import '../../core/dialog/dialog.dart';

import '../../data/models/register/user_regester_request.dart';
import '../../domain/repository_concrete/register_repository.dart';

@injectable
class RegesterViewModel extends ChangeNotifier {
  bool isSecure = true;
  bool confirmPassword = true;
  String? dialogMessageRegester;
  String? dialogMessageLogin;
  RegisterUseCase registerUseCase;

  @factoryMethod
  RegesterViewModel({required this.registerUseCase});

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
    var result = await registerUseCase.invoke(regesterRequest);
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
