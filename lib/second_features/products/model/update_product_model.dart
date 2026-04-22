class UpdateProductModel {
  bool? succeeded;
  ProductData? data;
  String? message;
  List<dynamic>? errors;

  UpdateProductModel.fromJson(Map<String, dynamic> json) {
    succeeded = json['succeeded'];
    data = json['data'] != null
        ? ProductData.fromJson(json['data'])
        : null;
    message = json['message'];
    errors = json['errors'];
  }
}

class ProductData {
  String? id;
  String? name;
  String? description;
  int? availableQuantity;
  int? minimumOrder;
  String? activityType;
  double? price;
  bool? isAvailable;

  ProductData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    availableQuantity = json['availableQuantity'];
    minimumOrder = json['minimumOrder'];
    activityType = json['activityType'];
    price = (json['price'] as num).toDouble();
    isAvailable = json['isAvailable'];
  }
}