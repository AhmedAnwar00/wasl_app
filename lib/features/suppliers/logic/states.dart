abstract class SupplierStates {}

class SupplierInitialState extends SupplierStates {}

class SupplierLoadingState extends SupplierStates {}

class SupplierSuccessState extends SupplierStates {}

class SupplierErrorState extends SupplierStates {
  final String error;

  SupplierErrorState(this.error);
}

class ChangeSelectedSupplierState extends SupplierStates {}