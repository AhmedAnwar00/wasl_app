abstract class SupplierRegisterStates {}

class SupplierRegisterInitialState
    extends SupplierRegisterStates {}

class SupplierRegisterLoadingState
    extends SupplierRegisterStates {}

class SupplierRegisterSuccessState
    extends SupplierRegisterStates {
  final String message;

  SupplierRegisterSuccessState(
      this.message);
}

class SupplierRegisterErrorState
    extends SupplierRegisterStates {
  final String error;

  SupplierRegisterErrorState(
      this.error);
}

class ChangeActivityState
    extends SupplierRegisterStates {}