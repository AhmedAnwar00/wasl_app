class SecondLoginModel {
  final bool succeeded;
  final String message;
  final List<dynamic> errors;
  final SecondLoginData? data;

  SecondLoginModel({
    required this.succeeded,
    required this.message,
    required this.errors,
    this.data,
  });

  factory SecondLoginModel.fromJson(
      Map<String, dynamic> json) {
    return SecondLoginModel(
      succeeded: json['succeeded'],
      message: json['message'],
      errors: json['errors'],
      data: json['data'] != null
          ? SecondLoginData.fromJson(
        json['data'],
      )
          : null,
    );
  }
}

class SecondLoginData {
  final String id;
  final String email;
  final String accessToken;
  final String refreshToken;
  final List<dynamic> roles;

  SecondLoginData({
    required this.id,
    required this.email,
    required this.accessToken,
    required this.refreshToken,
    required this.roles,
  });

  factory SecondLoginData.fromJson(
      Map<String, dynamic> json) {
    return SecondLoginData(
      id: json['id'],
      email: json['email'],
      accessToken: json['accessToken'],
      refreshToken:
      json['refreshToken'],
      roles: json['roles'],
    );
  }
}