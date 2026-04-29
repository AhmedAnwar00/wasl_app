abstract class SupplierOrdersStates {}

class SupplierOrdersInitialState
    extends SupplierOrdersStates {}

class SupplierOrdersLoadingState
    extends SupplierOrdersStates {}

class SupplierOrdersSuccessState
    extends SupplierOrdersStates {}

class SupplierOrdersErrorState
    extends SupplierOrdersStates {
  final String error;

  SupplierOrdersErrorState(this.error);
}

class ChangeOrdersTabState
    extends SupplierOrdersStates {}