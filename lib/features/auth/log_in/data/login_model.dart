class LoginModel {
  final bool succeeded;
  final String message;
  final List<dynamic> errors;
  final LoginData? data;

  LoginModel({
    required this.succeeded,
    required this.message,
    required this.errors,
    this.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      succeeded: json['succeeded'],
      message: json['message'],
      errors: json['errors'],
      data: json['data'] != null
          ? LoginData.fromJson(json['data'])
          : null,
    );
  }
}

class LoginData {
  final String id;
  final String email;
  final String accessToken;
  final String refreshToken;
  final List<dynamic> roles;
  final String accessTokenExpiration;
  final String refreshTokenExpiration;

  LoginData({
    required this.id,
    required this.email,
    required this.accessToken,
    required this.refreshToken,
    required this.roles,
    required this.accessTokenExpiration,
    required this.refreshTokenExpiration,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      id: json['id'],
      email: json['email'],
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
      roles: json['roles'],
      accessTokenExpiration:
      json['accessTokenExpiration'],
      refreshTokenExpiration:
      json['refreshTokenExpiration'],
    );
  }
}