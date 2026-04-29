class OrderDetailsModel {
  final String id;
  final String orderNumber;
  final String status;
  final double totalAmount;
  final String createdAt;
  final String storeOwnerId;
  final String supplierId;
  final String supplierName;
  final String supplierCity;
  final String supplierPhone;
  final String supplierEmail;
  final String notes;
  final String deliveryAddress;
  final String trackingNumber;
  final String expectedDeliveryDate;
  final List<OrderItemModel> items;
  final List<OrderTimelineModel> timeline;

  OrderDetailsModel({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.totalAmount,
    required this.createdAt,
    required this.storeOwnerId,
    required this.supplierId,
    required this.supplierName,
    required this.supplierCity,
    required this.supplierPhone,
    required this.supplierEmail,
    required this.notes,
    required this.deliveryAddress,
    required this.trackingNumber,
    required this.expectedDeliveryDate,
    required this.items,
    required this.timeline,
  });

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    return OrderDetailsModel(
      id: data['id'] ?? '',
      orderNumber: data['orderNumber'] ?? '',
      status: data['status'] ?? '',
      totalAmount: (data['totalAmount'] ?? 0).toDouble(),
      createdAt: data['createdAt'] ?? '',
      storeOwnerId: data['storeOwnerId'] ?? '',
      supplierId: data['supplierId'] ?? '',
      supplierName: data['supplierName'] ?? '',
      supplierCity: data['supplierCity'] ?? '',
      supplierPhone: data['supplierPhone'] ?? '',
      supplierEmail: data['supplierEmail'] ?? '',
      notes: data['notes'] ?? '',
      deliveryAddress: data['deliveryAddress'] ?? '',
      trackingNumber: data['trackingNumber'] ?? '',
      expectedDeliveryDate: data['expectedDeliveryDate'] ?? '',
      items: (data['items'] as List)
          .map((e) => OrderItemModel.fromJson(e))
          .toList(),
      timeline: (data['timeline'] as List)
          .map((e) => OrderTimelineModel.fromJson(e))
          .toList(),
    );
  }
}

class OrderItemModel {
  final String productId;
  final String productName;
  final int quantity;
  final double unitPrice;
  final double totalPrice;
  final String details;

  OrderItemModel({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
    required this.details,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      productId: json['productId'] ?? '',
      productName: json['productName'] ?? '',
      quantity: json['quantity'] ?? 0,
      unitPrice: (json['unitPrice'] ?? 0).toDouble(),
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      details: json['details'] ?? '',
    );
  }
}

class OrderTimelineModel {
  final String title;
  final bool isCompleted;
  final bool isCurrent;

  OrderTimelineModel({
    required this.title,
    required this.isCompleted,
    required this.isCurrent,
  });

  factory OrderTimelineModel.fromJson(Map<String, dynamic> json) {
    return OrderTimelineModel(
      title: json['title'] ?? '',
      isCompleted: json['isCompleted'] ?? false,
      isCurrent: json['isCurrent'] ?? false,
    );
  }
}