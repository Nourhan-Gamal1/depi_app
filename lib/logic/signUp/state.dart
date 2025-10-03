

class SignUpStates{}
class SignUpInitialState extends SignUpStates{}
class SignUpLoadingState extends SignUpStates{}
class SignUpSuccessState extends SignUpStates{}
class SignUpErrorState extends SignUpStates {
  String err;
  SignUpErrorState({required this.err});
}

























// class SignUpState {}

// class SignUpInitialState extends SignUpState {}

// class SignUpLoadingState extends SignUpState {}

// class SignUpSuccessState extends SignUpState {}

// class SignUpErrorState extends SignUpState {
//   String err;
//   SignUpErrorState({required this.err});
// }
