abstract class ProductAddStates {}

class ProductAddInitialState extends ProductAddStates {}

class ProductAddLoadingState extends ProductAddStates {}

class ProductAddSuccessState extends ProductAddStates {
  final String message;

  ProductAddSuccessState(this.message);
}

class ProductAddErrorState extends ProductAddStates {
  final String error;

  ProductAddErrorState(this.error);
}