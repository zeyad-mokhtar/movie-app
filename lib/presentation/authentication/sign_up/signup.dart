import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/routes_manger.dart';
import 'package:movie/core/widget/custom_elvated_button.dart';
import 'package:movie/core/widget/custom_text_form_filed.dart';
import 'package:movie/data/repository_impl/register_repository.dart';
import 'package:provider/provider.dart';

import '../../../data/apis_service/apis_service.dart';
import '../../../data/source_data_impl/register_source_data_api.dart';
import '../../../provider/auth_view_model.dart';
import '../widget/custom_text_button.dart';
import '../../../data/models/register/user_regester_request.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  late TextEditingController controllerName;

  late TextEditingController controllerEmail;
  late TextEditingController controllerPassword;
  late TextEditingController controllerConfirmPassword;
  late TextEditingController controllerPhone;

  late AuthViewModel myProvider;
  final _formKey=GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    controllerName = TextEditingController();
    controllerEmail = TextEditingController();
    controllerPassword = TextEditingController();
    controllerConfirmPassword = TextEditingController();
    controllerPhone = TextEditingController();
    myProvider = AuthViewModel(
        resgisterRepository: RegisterRepositoryImpl(
            dataSource: RegisterSourceDataApiImpl(apisService: ApisService())));
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controllerPassword.dispose();
    controllerConfirmPassword.dispose();
    controllerName.dispose();
    controllerEmail.dispose();
    controllerPhone.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back)),
        title: Text('Register'),
      ),
      body: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16),
        child: ChangeNotifierProvider.value(
          value: myProvider,
          child: Consumer<AuthViewModel>(
            builder: (context, myProvider, child) {
              return Padding(
                padding: REdgeInsets.symmetric(horizontal: 16),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: 120.h,
                        ),
                        CustomTextFormFiled(
                          validate: (value) {
                            if(value!.length<3){
                              return 'name must be longer than 3 chractars';
                            }
                          },
                            controller: controllerName,
                            title: 'Name',
                            preffixIcon: Icons.account_box_rounded),
                        SizedBox(
                          height: 16.h,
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
                          height: 16.h,
                        ),
                        CustomTextFormFiled(
                          validate: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Password required';
                            }else if(value.length<8){
                              return 'Password must be strong';

                            }

                          },

                          controller: controllerPassword,
                          title: 'Password',
                          preffixIcon: Icons.lock,
                          onClick: myProvider.clickPassword,
                          isSecure: myProvider.isSecure,
                          suffixIcon: myProvider.isSecure
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        SizedBox(
                          height: 16.h,
                        ),
                        CustomTextFormFiled(
                          validate: (value) {
                            if (value == null || value.isEmpty) {
                              return 'ConfirmPassword required';
                            }else if(value.length<8){
                              return 'ConfirmPassword must be strong';

                            }

                          },
                          controller: controllerConfirmPassword,
                          title: 'ConfirmPassword',
                          preffixIcon: Icons.lock,
                          onClick: myProvider.clickConfirmPassword,
                          isSecure: myProvider.confirmPassword,
                          suffixIcon: myProvider.confirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        SizedBox(
                          height: 16.h,
                        ),
                        CustomTextFormFiled(
                          validate: (value) {
                            if (value == null || value.isEmpty) {
                              return 'number Phone required';
                            } else if (value.length<11) {
                              return 'invalid number phone';
                            }
                            return null;

                          },
                          controller: controllerPhone,
                          title: 'Phone',
                          preffixIcon: Icons.phone,
                        ),
                        SizedBox(
                          height: 16.h,
                        ),
                        CustomElvatedButton(
                            title: 'Create Account', onClick: _onClick),
                        SizedBox(
                          height: 17.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already Have Account?',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            CustomTextButton(
                              title: 'login',
                              onClick: () {
                                Navigator.pushNamed(context, RoutesManger.signIn);
                              },
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _onClick() {
    if(_formKey.currentState!.validate()){
      UserRegesterRequest request = UserRegesterRequest(
        name: controllerName.text,
        email: controllerEmail.text,
        password: controllerPassword.text,
        confirmPassword: controllerConfirmPassword.text,
        phone: controllerPhone.text,
        avatarId: 2,
      );

      myProvider.signUp(request, context);
    }

  }
}
