import 'package:depi_app/logic/loginSecure/state.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecurityLoginCubit extends Cubit<SecurityLoginStates> {
  SecurityLoginCubit() : super(SecurityLoginInitialState());
  Dio dio = Dio();

  ///func to Login with email & password in a secure way with token
  Future securityLogin({
    required String email,
    required String password,
  }) async {
    emit(SecurityLoginLoadingState());
    try {
      final response = await dio.post(
        "https://yourapi.com/login",
        data: {"email": email, "password": password},
      );
      if (response.statusCode == 200) {
        final token = response.data['data']['token'];
        final storage = FlutterSecureStorage();
        await storage.write(key: 'user_token', value: token);
      }
    } catch (e) {
      emit(SecurityLoginErrorState(err: e.toString()));
    }
  }
}
