class UpdateProfileRequest {
  String name;
  String phone;
  int avatarId;

  UpdateProfileRequest({
    required this.name,
    required this.phone,
    required this.avatarId,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "phone": phone,
      "avaterId": avatarId,
    };
  }
}
