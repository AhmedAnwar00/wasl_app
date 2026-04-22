class SupplierModel {
  final bool succeeded;
  final String message;
  final List<dynamic> errors;
  final List<SupplierData> listOfData;

  SupplierModel({
    required this.succeeded,
    required this.message,
    required this.errors,
    required this.listOfData,
  });

  factory SupplierModel.fromJson(
      Map<String, dynamic> json) {
    return SupplierModel(
      succeeded: json['succeeded'],
      message: json['message'],
      errors: json['errors'],
      listOfData:
      (json['listOfData'] as List)
          .map((e) =>
          SupplierData.fromJson(e))
          .toList(),
    );
  }
}

class SupplierData {
  final String supplierId;
  final String businessName;
  final String city;
  final String activityType;
  final String businessDescription;
  final String email;
  final String phoneNumber;

  SupplierData({
    required this.supplierId,
    required this.businessName,
    required this.city,
    required this.activityType,
    required this.businessDescription,
    required this.email,
    required this.phoneNumber,
  });

  factory SupplierData.fromJson(
      Map<String, dynamic> json) {
    return SupplierData(
      supplierId: json['supplierId'],
      businessName: json['businessName'],
      city: json['city'],
      activityType: json['activityType'],
      businessDescription:
      json['businessDescription'],
      email: json['email'],
      phoneNumber:
      json['phoneNumber'],
    );
  }
}