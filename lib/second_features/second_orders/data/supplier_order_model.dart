class SupplierOrdersModel {
  bool? succeeded;
  String? message;
  List<String>? errors;
  List<OrderData>? data;

  SupplierOrdersModel({
    this.succeeded,
    this.message,
    this.errors,
    this.data,
  });

  SupplierOrdersModel.fromJson(Map<String, dynamic> json) {
    succeeded = json['succeeded'];
    message = json['message'];

    if (json['errors'] != null) {
      errors = List<String>.from(json['errors']);
    }

    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data!.add(OrderData.fromJson(v));
      });
    }
  }
}

class OrderData {
  String? id;
  String? status;
  String? createdAt;
  num? totalPrice;

  StoreOwner? storeOwner;
  TrackingInfo? trackingInfo;

  List<OrderItem>? items;

  OrderData({
    this.id,
    this.status,
    this.createdAt,
    this.totalPrice,
    this.storeOwner,
    this.trackingInfo,
    this.items,
  });

  OrderData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    status = json['status'];
    createdAt = json['createdAt'];
    totalPrice = json['totalPrice'];

    storeOwner = json['storeOwner'] != null
        ? StoreOwner.fromJson(json['storeOwner'])
        : null;

    trackingInfo = json['trackingInfo'] != null
        ? TrackingInfo.fromJson(json['trackingInfo'])
        : null;

    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items!.add(OrderItem.fromJson(v));
      });
    }
  }
}

class StoreOwner {
  String? id;
  String? name;
  String? email;
  String? phone;

  StoreOwner({
    this.id,
    this.name,
    this.email,
    this.phone,
  });

  StoreOwner.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
  }
}

class TrackingInfo {
  String? trackingNumber;
  String? company;
  String? notes;

  TrackingInfo({
    this.trackingNumber,
    this.company,
    this.notes,
  });

  TrackingInfo.fromJson(Map<String, dynamic> json) {
    trackingNumber = json['trackingNumber'];
    company = json['company'];
    notes = json['notes'];
  }
}

class OrderItem {
  String? productId;
  String? productName;
  int? quantity;
  num? price;

  OrderItem({
    this.productId,
    this.productName,
    this.quantity,
    this.price,
  });

  OrderItem.fromJson(Map<String, dynamic> json) {
    productId = json['productId'];
    productName = json['productName'];
    quantity = json['quantity'];
    price = json['price'];
  }
}