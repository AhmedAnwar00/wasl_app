class ProfileModel {
  final bool succeeded;
  final String message;
  final List<dynamic> errors;
  final ProfileData? data;

  ProfileModel({
    required this.succeeded,
    required this.message,
    required this.errors,
    this.data,
  });

  factory ProfileModel.fromJson(
      Map<String, dynamic> json) {
    return ProfileModel(
      succeeded: json['succeeded'],
      message: json['message'],
      errors: json['errors'],
      data: json['data'] != null
          ? ProfileData.fromJson(json['data'])
          : null,
    );
  }
}

class ProfileData {
  final String userId;
  final String email;
  final bool isDeleted;
  final String status;
  final String approvalStatus;
  final String activityType;

  ProfileData({
    required this.userId,
    required this.email,
    required this.isDeleted,
    required this.status,
    required this.approvalStatus,
    required this.activityType,
  });

  factory ProfileData.fromJson(
      Map<String, dynamic> json) {
    return ProfileData(
      userId: json['userId'],
      email: json['email'],
      isDeleted: json['isDeleted'],
      status: json['status'],
      approvalStatus: json['approvalStatus'],
      activityType: json['activityType'],
    );
  }
}