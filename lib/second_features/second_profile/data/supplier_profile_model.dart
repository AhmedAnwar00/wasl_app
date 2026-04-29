class SupplierProfileModel {
  final bool succeeded;
  final String message;
  final List<dynamic> errors;
  final SupplierProfileData data;

  SupplierProfileModel({
    required this.succeeded,
    required this.message,
    required this.errors,
    required this.data,
  });

  factory SupplierProfileModel.fromJson(Map<String, dynamic> json) {
    return SupplierProfileModel(
      succeeded: json['succeeded'],
      message: json['message'],
      errors: json['errors'],
      data: SupplierProfileData.fromJson(json['data']),
    );
  }
}

class SupplierProfileData {
  final String userId;
  final String email;
  final String phoneNumber;
  final String status;
  final String businessName;
  final String approvalStatus;
  final String activityType;
  final String city;
  final String businessDescription;

  SupplierProfileData({
    required this.userId,
    required this.email,
    required this.phoneNumber,
    required this.status,
    required this.businessName,
    required this.approvalStatus,
    required this.activityType,
    required this.city,
    required this.businessDescription,
  });

  factory SupplierProfileData.fromJson(Map<String, dynamic> json) {
    return SupplierProfileData(
      userId: json['userId'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      status: json['status'] ?? '',
      businessName: json['businessName'] ?? '',
      approvalStatus: json['approvalStatus'] ?? '',
      activityType: json['activityType'] ?? '',
      city: json['city'] ?? '',
      businessDescription: json['businessDescription'] ?? '',
    );
  }
}