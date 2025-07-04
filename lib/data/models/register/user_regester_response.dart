import 'package:movie/data/models/register/user_data.dart';

class UserRegisterResponse {
  final String message;
  final UserData? data;

  UserRegisterResponse({
    required this.message,
    this.data,
  });

  factory UserRegisterResponse.fromJson(Map<String, dynamic> json) {
    String parsedMessage = "";
    if (json['message'] is String) {
      parsedMessage = json['message'];
    } else if (json['message'] is List) {
      parsedMessage = (json['message'] as List).join('\n');
    }

    return UserRegisterResponse(
      message: parsedMessage,
      data: json['data'] != null ? UserData.fromJson(json['data']) : null,
    );
  }

// UserRegisterResponse.fromJson(Map<String, dynamic> json)
//   : this(
//       message: json['message'],
//       statusCode: json['statusCode'],
//       error: json['error'],
//       data: json['data'] != null ? UserRegisteredData.fromJson(json['data']) : null,
//     );
}
