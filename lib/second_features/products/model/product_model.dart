class ProductModel {
  final bool succeeded;
  final List<ProductData> listOfData;
  final String message;

  ProductModel({
    required this.succeeded,
    required this.listOfData,
    required this.message,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      succeeded: json['succeeded'],
      listOfData: (json['listOfData'] as List)
          .map((e) => ProductData.fromJson(e))
          .toList(),
      message: json['message'],
    );
  }
}

class ProductData {
  final String id;
  final String name;
  final String description;
  final int availableQuantity;
  final int minimumOrder;
  final String activityType;
  final double price;
  final bool isAvailable;
  final Supplier supplier;

  ProductData({
    required this.id,
    required this.name,
    required this.description,
    required this.availableQuantity,
    required this.minimumOrder,
    required this.activityType,
    required this.price,
    required this.isAvailable,
    required this.supplier,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) {
    return ProductData(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      availableQuantity: json['availableQuantity'],
      minimumOrder: json['minimumOrder'],
      activityType: json['activityType'],
      price: (json['price'] as num).toDouble(),
      isAvailable: json['isAvailable'],
      supplier: Supplier.fromJson(json['supplier']),
    );
  }
}

class Supplier {
  final String userId;
  final String email;
  final String phoneNumber;
  final String businessName;
  final String city;

  Supplier({
    required this.userId,
    required this.email,
    required this.phoneNumber,
    required this.businessName,
    required this.city,
  });

  factory Supplier.fromJson(Map<String, dynamic> json) {
    return Supplier(
      userId: json['userId'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      businessName: json['businessName'],
      city: json['city'],
    );
  }
}