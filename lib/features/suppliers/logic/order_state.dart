abstract class OrderState {}

class OrderInitial extends OrderState {}

class CreateOrderLoading extends OrderState {}

class CreateOrderSuccess extends OrderState {
  final Map<String, dynamic> orderData;

  CreateOrderSuccess(this.orderData);
}

class CreateOrderError extends OrderState {
  final String error;

  CreateOrderError(this.error);
}