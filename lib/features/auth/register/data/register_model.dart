class RegisterModel {
  final bool succeeded;
  final String message;
  final List<dynamic> errors;
  final RegisterData? data;

  RegisterModel({
    required this.succeeded,
    required this.message,
    required this.errors,
    this.data,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      succeeded: json['succeeded'],
      message: json['message'],
      errors: json['errors'],
      data: json['data'] != null
          ? RegisterData.fromJson(json['data'])
          : null,
    );
  }
}

class RegisterData {
  final String id;
  final String userName;
  final String email;
  final bool requiresEmailConfirmation;

  RegisterData({
    required this.id,
    required this.userName,
    required this.email,
    required this.requiresEmailConfirmation,
  });

  factory RegisterData.fromJson(Map<String, dynamic> json) {
    return RegisterData(
      id: json['id'],
      userName: json['userName'],
      email: json['email'],
      requiresEmailConfirmation: json['requiresEmailConfirmation'],
    );
  }
}