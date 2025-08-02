import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/assets_manger.dart';
import 'package:movie/core/resources/routes_manger.dart';
import 'package:movie/core/widget/custom_elvated_button.dart';
import 'package:movie/core/widget/custom_text_form_filed.dart';
import 'package:movie/data/repository_impl/login_repository.dart';
import 'package:movie/data/source_data_concrete/auth_source_data_contrect/login_source_data_local.dart';
import 'package:movie/data/source_data_impl/login_shared_prefs_local_datasource.dart';
import 'package:movie/data/source_data_impl/login_source_data_api.dart';
import 'package:movie/data/source_data_impl/login_source_data_impl.dart';
import 'package:movie/presentation/view_model/login_view_model.dart';
import 'package:provider/provider.dart';

import '../../../data/apis_service/apis_service.dart';
import '../widget/custom_divider.dart';
import '../widget/custom_text_button.dart';
import '../../../data/models/login/user_login_request.dart';

class SignIn extends StatefulWidget {
  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  late TextEditingController controllerEmail;
  late TextEditingController controllerPassword;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controllerEmail = TextEditingController();
    controllerPassword = TextEditingController();


  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controllerEmail.dispose();
    controllerPassword.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final myProvider = Provider.of<LoginViewModel>(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 19),
          child: Padding(
            padding: REdgeInsets.symmetric(horizontal: 19),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 67.h,
                    ),
                    Center(
                      child: Image.asset(
                        ImagesManger.signInLogo,
                      ),
                    ),
                    SizedBox(
                      height: 69.h,
                    ),
                    CustomTextFormFiled(
                        validate: (value) {
                          if (value == null || value.isEmpty) {
                            return ' email required';
                          }
                          String pattern =
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
                          RegExp regex = RegExp(pattern);
                          if (!regex.hasMatch(value)) {
                            return 'The email is invalid';
                          }
                          return null;
                        },
                        controller: controllerEmail,
                        title: 'Email',
                        preffixIcon: Icons.email_sharp),
                    SizedBox(
                      height: 22.h,
                    ),
                    CustomTextFormFiled(
                      controller: controllerPassword,
                      title: 'Password',
                      preffixIcon: Icons.lock,
                      suffixIcon: myProvider.isSecure
                          ? Icons.visibility_off
                          : Icons.visibility,
                      onClick: myProvider.clickPassword,
                      isSecure: myProvider.isSecure,
                    ),
                    SizedBox(
                      height: 12.h,
                    ),
                    Align(
                        alignment: Alignment.centerRight,
                        child: CustomTextButton(
                            onClick: () {
                              Navigator.pushNamed(
                                  context, RoutesManger.resrtPassword);
                            },
                            title: 'Forget Password ?')),
                    SizedBox(
                      height: 20.h,
                    ),
                    CustomElvatedButton(title: 'login', onClick: ()  {
                      if (_formKey.currentState!.validate()) {
                        UserLoginRequest login = UserLoginRequest(
                            email: controllerEmail.text, password: controllerPassword.text);
                        myProvider.signIn(login, context);
                      }
                    },),
                    SizedBox(
                      height: 33.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Don’t Have Account ?',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        CustomTextButton(
                            onClick: () {
                              Navigator.pushNamed(
                                  context, RoutesManger.signUp);
                            },
                            title: 'Create One'),
                      ],
                    ),
                    SizedBox(
                      height: 27.h,
                    ),
                    CustomDivider(),
                    SizedBox(
                      height: 28.h,
                    ),
                    CustomElvatedButton(
                        image: SvgManger.signInWithGoogle,
                        title: 'Login With Google',
                        onClick: () {})
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }


}
