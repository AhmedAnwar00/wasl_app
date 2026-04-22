abstract class SecondLoginStates {}

class SecondLoginInitialState
    extends SecondLoginStates {}

class SecondLoginLoadingState
    extends SecondLoginStates {}

class SecondLoginSuccessState
    extends SecondLoginStates {
  final String message;

  SecondLoginSuccessState(
      this.message);
}

class SecondLoginErrorState
    extends SecondLoginStates {
  final String error;

  SecondLoginErrorState(
      this.error);
}

class ChangePasswordVisibilityState
    extends SecondLoginStates {}