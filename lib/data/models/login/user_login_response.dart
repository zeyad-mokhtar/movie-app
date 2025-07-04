class UserLoginResponse {
  String? message;
  String? token;

  UserLoginResponse({required this.message, required this.token});

  UserLoginResponse.fromJson(Map<String, dynamic> json)
      : this(
          message: json['message'],
          token: json['data'],
        );
}
