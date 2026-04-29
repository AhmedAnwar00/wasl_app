import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/cache_helper.dart';
import '../../../../../core/services/dio_helper.dart';
import '../model/second_login_model.dart';
import 'second_login_states.dart';

class SecondLoginCubit extends Cubit<SecondLoginStates> {
  SecondLoginCubit() : super(SecondLoginInitialState());

  static SecondLoginCubit get(BuildContext context) =>
      BlocProvider.of(context);

  SecondLoginModel? secondLoginModel;

  bool isPassword = true;

  IconData suffix = Icons.visibility_outlined;

  void changePasswordVisibility() {
    isPassword = !isPassword;

    suffix = isPassword
        ? Icons.visibility_outlined
        : Icons.visibility_off_outlined;

    emit(ChangePasswordVisibilityState());
  }

  void userLogin({
    required String email,
    required String password,
  }) {
    emit(SecondLoginLoadingState());

    DioHelper.postData(
      url: 'Authentication/Login',
      data: {
        "email": email,
        "password": password,
      },
    ).then((value) {
      print("LOGIN SUCCESS 👉 ${value.data}");

      secondLoginModel =
          SecondLoginModel.fromJson(value.data);

      /// حفظ التوكن
      CacheHelper.saveData(
        key: 'token',
        value: secondLoginModel!.data!.accessToken,
      );

      emit(
        SecondLoginSuccessState(
          secondLoginModel!.message,
        ),
      );
    }).catchError((error) {
      print("LOGIN ERROR 👉 $error");

      if (error is DioException) {
        print("RESPONSE 👉 ${error.response?.data}");

        emit(
          SecondLoginErrorState(
            error.response?.data['message'] ??
                'حدث خطأ',
          ),
        );
      } else {
        emit(
          SecondLoginErrorState(
            error.toString(),
          ),
        );
      }
    });
  }
}