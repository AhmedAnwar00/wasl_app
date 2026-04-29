abstract class DeleteProductStates {}

class DeleteProductInitialState
    extends DeleteProductStates {}

class DeleteProductLoadingState
    extends DeleteProductStates {}

class DeleteProductSuccessState
    extends DeleteProductStates {
  final String message;

  DeleteProductSuccessState(
      this.message);
}

class DeleteProductErrorState
    extends DeleteProductStates {
  final String error;

  DeleteProductErrorState(
      this.error);
}