class SecurityLoginStates{}
class SecurityLoginInitialState extends SecurityLoginStates{}
class SecurityLoginLoadingState extends SecurityLoginStates{}
class SecurityLoginSuccessState extends SecurityLoginStates{}
class SecurityLoginErrorState extends SecurityLoginStates {
  String err;
  SecurityLoginErrorState({required this.err});
}