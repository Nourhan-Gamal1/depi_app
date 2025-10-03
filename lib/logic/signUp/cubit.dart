import 'package:depi_app/logic/signUp/state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpCubit extends Cubit<SignUpStates> {
  SignUpCubit() : super(SignUpInitialState());

  ///func to signup with email & password

  Future signUp({required String email, required String pass}) async {
    emit(SignUpLoadingState());
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: pass,
      );
      emit(SignUpSuccessState());
    } catch (e) {
      emit(SignUpErrorState(err: e.toString()));
    }
  }
}

// import 'package:depi_app/logic/signUp/state.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class SignUpCubit extends Cubit<SignUpState> {
//   SignUpCubit() : super(SignUpInitialState());

//   //func to create user account with email & pass
//   Future SignUp({required String Email, required String pass}) async {
//     emit(SignUpLoadingState());
//     try {
//     await  FirebaseAuth.instance.createUserWithEmailAndPassword(
//         email: Email,
//         password: pass,
//       );
//       emit(SignUpSuccessState());
//     } catch (e) {
//       emit(SignUpErrorState(err: e.toString()));
//     }
//   }
// }
