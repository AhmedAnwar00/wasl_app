class SupplierRegisterModel {
  final bool succeeded;
  final String message;
  final List<dynamic> errors;
  final SupplierRegisterData? data;

  SupplierRegisterModel({
    required this.succeeded,
    required this.message,
    required this.errors,
    this.data,
  });

  factory SupplierRegisterModel.fromJson(
      Map<String, dynamic> json) {
    return SupplierRegisterModel(
      succeeded: json['succeeded'],
      message: json['message'],
      errors: json['errors'],
      data: json['data'] != null
          ? SupplierRegisterData.fromJson(
        json['data'],
      )
          : null,
    );
  }
}

class SupplierRegisterData {
  final String id;
  final String userName;
  final String email;
  final bool requiresEmailConfirmation;

  SupplierRegisterData({
    required this.id,
    required this.userName,
    required this.email,
    required this.requiresEmailConfirmation,
  });

  factory SupplierRegisterData.fromJson(
      Map<String, dynamic> json) {
    return SupplierRegisterData(
      id: json['id'],
      userName: json['userName'],
      email: json['email'],
      requiresEmailConfirmation:
      json['requiresEmailConfirmation'],
    );
  }
}