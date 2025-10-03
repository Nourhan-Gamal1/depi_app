import 'package:depi_app/logic/Login/state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginInitialState());

  ///func to Login with email & password

  Future Login({required String email, required String pass}) async {
    emit(LoginLoadingState());
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: pass,
      );
      emit(LoginSuccessState());
    } catch (e) {
      emit(LoginErrorState(err: e.toString()));
    }
  }
}




























// import 'package:depi_app/logic/login/state.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class LoginCubit extends Cubit<LoginState> {
//   LoginCubit() : super(LoginInitialState(email: '', password: ''));

//   //func to create user account with email & pass
//   Future Login({required String Email, required String pass}) async {
//     emit(LoginLoadingState(email: Email, password: pass));
//     try {
//       await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: Email,
//         password: pass,
//       );
//       emit(LoginSuccessState(email: Email, password: pass));
//     } catch (e) {
//       emit(LoginErrorState(err: e.toString(), email: Email, password: pass));
//     }
//   }

//   //func to save login
//   Future<void> saveLogin(String EmailValue, String PassValue) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setString('emailValue', EmailValue);
//     await prefs.setString('passwordValue', PassValue);
//   }

//   //func to get login
//   Future<void> getLogin() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final emaill = prefs.getString('emailValue')??'';
//     final passwordd = prefs.getString('passwordValue')??'';
//     emit(LoginState(email: emaill, password: passwordd));
//   }
// }
