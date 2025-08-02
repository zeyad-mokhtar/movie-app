import 'package:movie/domain/entity/profile_entity.dart';

class ProfileDataModel {
  final String id;
  final String email;
  final String password;
  final String name;
  final String phone;
  final int avaterId;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProfileDataModel({
    required this.id,
    required this.email,
    required this.password,
    required this.name,
    required this.phone,
    required this.avaterId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProfileDataModel.fromJson(Map<String, dynamic> json) {
    return ProfileDataModel(
      id: json['_id'],
      email: json['email'],
      password: json['password'],
      name: json['name'],
      phone: json['phone'],
      avaterId: json['avaterId'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
ProfileEntity toEntity(){
    return ProfileEntity(name: name);
}
}
