abstract class UpdateProductStates {}

class UpdateProductInitialState
    extends UpdateProductStates {}

class UpdateProductLoadingState
    extends UpdateProductStates {}

class UpdateProductSuccessState
    extends UpdateProductStates {
  final String message;

  UpdateProductSuccessState(this.message);
}

class UpdateProductErrorState
    extends UpdateProductStates {
  final String error;

  UpdateProductErrorState(this.error);
}