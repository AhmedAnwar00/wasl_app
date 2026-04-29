class OrderRequestModel {
  final String supplierId;
  final String deliveryAddress;
  final String notes;
  final List<OrderItem> items;

  OrderRequestModel({
    required this.supplierId,
    required this.deliveryAddress,
    required this.notes,
    required this.items,
  });

  Map<String, dynamic> toJson() {
    return {
      "supplierId": supplierId,
      "deliveryAddress": deliveryAddress,
      "notes": notes,
      "items": items.map((e) => e.toJson()).toList(),
    };
  }
}

class OrderItem {
  final String productId;
  final int quantity;
  final String details;

  OrderItem({
    required this.productId,
    required this.quantity,
    required this.details,
  });

  Map<String, dynamic> toJson() {
    return {
      "productId": productId,
      "quantity": quantity,
      "details": details,
    };
  }
}