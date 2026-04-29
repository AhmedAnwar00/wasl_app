class DeleteProductModel {
  bool? succeeded;
  String? message;
  List<dynamic>? errors;

  DeleteProductModel.fromJson(
      Map<String, dynamic> json) {
    succeeded = json['succeeded'];
    message = json['message'];
    errors = json['errors'];
  }
}