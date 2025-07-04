
class UserLoginRequest {
  String email;
  String password;

  UserLoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
      };
}
