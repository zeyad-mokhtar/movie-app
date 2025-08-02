
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/colors_manger.dart';
import 'package:movie/core/resources/routes_manger.dart';
import 'package:movie/core/widget/custom_elvated_button.dart';
import 'package:movie/core/widget/custom_text_form_filed.dart';
import 'package:movie/presentation/view_model/profile_view_model.dart';
import 'package:provider/provider.dart';

import '../../../../../data/source_data_impl/login_shared_prefs_local_datasource.dart';

class UpdateProfile extends StatefulWidget {
  const UpdateProfile({super.key});

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
  final LoginSharedPrefsLocalDatasource _local =
      LoginSharedPrefsLocalDatasource();
  String token = '';
  late TextEditingController nameController;
  late TextEditingController phoneController;

  Future<void> _getToken() async {
    var result = await _local.getToken();
    setState(() {
      token = result;
    });
  }

  @override
  void initState() {
    nameController = TextEditingController();
    phoneController = TextEditingController();
    _getToken();
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var myProvider = context.read<ProfileViewModel>();

    return Scaffold(
      appBar: AppBar(title: Text(" update screen")),
      body: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 200.h,
            ),
            CustomTextFormFiled(
                controller: nameController,
                title: "name",
                preffixIcon: Icons.person),
            SizedBox(
              height: 19.h,
            ),
            CustomTextFormFiled(
                controller: phoneController,
                title: "Phone",
                preffixIcon: Icons.phone),
            SizedBox(
              height: 30.h,
            ),
            Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Reset Password",
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium!
                      .copyWith(fontWeight: FontWeight.w400),
                )),
            SizedBox(
              height: 170.h,
            ),
            CustomElvatedButton(
              title: "Delete Account",
              onClick: () async {
                var message = await myProvider.removeAccount(token);
                if (message == "Profile deleted successfully") {
                  Navigator.pushReplacementNamed(context, RoutesManger.signIn);
                }
              },
              colorTextButton: ColorsManger.white,
              colorButton: ColorsManger.red,
            ),
            SizedBox(
              height: 19.h,
            ),
            CustomElvatedButton(
              title: "Update Data",
              onClick: () async {
                 String message= await myProvider.updateProfileData(
                  token,
                  nameController.text,
                  1,
                  phoneController.text,
                );
                if (message == "Profile updated successfully") {
                  Navigator.pop(context);
                }
              },
            )
          ],
        ),
      ),
    );
  }
}
