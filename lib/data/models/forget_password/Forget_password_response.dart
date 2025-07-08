class ForgetPasswordResponse {
  String? oldPassword;
  String? newPassword;
  ForgetPasswordResponse({
      this.oldPassword, 
      this.newPassword,});

  ForgetPasswordResponse.fromJson(dynamic json) {
    oldPassword = json['oldPassword'];
    newPassword = json['newPassword'];
  }


  // Map<String, dynamic> toJson() {
  //   final map = <String, dynamic>{};
  //   map['oldPassword'] = oldPassword;
  //   map['newPassword'] = newPassword;
  //   return map;
  // }

}