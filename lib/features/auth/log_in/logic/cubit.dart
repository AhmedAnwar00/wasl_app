import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/features/auth/log_in/logic/states.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/services/cache_helper.dart';
import '../../../../core/services/dio_helper.dart';
import '../data/login_model.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginInitialState());

  static LoginCubit get(BuildContext context) =>
      BlocProvider.of(context);

  TextEditingController emailController =
  TextEditingController();

  TextEditingController passwordController =
  TextEditingController();

  bool isPassword = true;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    emit(LoginChangePasswordVisibilityState());
  }

  LoginModel? loginModel;

  void userLogin() {
    emit(LoginLoadingState());

    DioHelper.postData(
      url: ApiConstants.login,
      data: {
        "email": emailController.text,
        "password": passwordController.text,
      },
    ).then((value) async {
      loginModel = LoginModel.fromJson(value.data);

      await CacheHelper.saveData(
        key: 'token',
        value: loginModel!.data!.accessToken,
      );

      await CacheHelper.saveData(
        key: 'role',
        value: loginModel!.data!.roles[0],
      );

      emit(LoginSuccessState(loginModel!.message));
    }).catchError((error) {
      if (error is DioException) {
        emit(
          LoginErrorState(
            error.response?.data['message'] ??
                'حدث خطأ ما',
          ),
        );
      } else {
        emit(LoginErrorState(error.toString()));
      }
    });
  }
}