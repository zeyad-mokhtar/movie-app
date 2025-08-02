import 'package:movie/data/models/profile/profile_data_model.dart';

class ProfileResponse {
  final String message;
  final ProfileDataModel data;

  ProfileResponse({
    required this.message,
    required this.data,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
      message: json['message'],
      data: ProfileDataModel.fromJson(json['data']),
    );
  }
}
