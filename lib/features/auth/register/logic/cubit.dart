import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/services/dio_helper.dart';
import '../data/register_model.dart';
import 'states.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  RegisterCubit() : super(RegisterInitialState());

  static RegisterCubit get(BuildContext context) =>
      BlocProvider.of(context);

  /// controllers
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController =
  TextEditingController();
  TextEditingController businessNameController =
  TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController descriptionController =
  TextEditingController();

  /// dropdown values
  String role = 'StoreOwner';
  String activityType = 'ReadyMadeClothes';

  /// password visibility
  bool isPassword = true;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    emit(RegisterChangePasswordVisibilityState());
  }

  /// register
  RegisterModel? registerModel;

  void userRegister() {
    emit(RegisterLoadingState());

    DioHelper.postData(
      url: ApiConstants.register,
      data: {
        "email": emailController.text,
        "password": passwordController.text,
        "confirmPassword": confirmPasswordController.text,
        "role": role,
        "businessName": businessNameController.text,
        "phoneNumber": phoneController.text,
        "activityType": activityType,
        "city": cityController.text,
        "businessDescription":
        descriptionController.text,
      },
    ).then((value) {
      registerModel =
          RegisterModel.fromJson(value.data);

      if (registerModel!.succeeded) {
        emit(RegisterSuccessState(
            registerModel!.message));
      } else {
        emit(RegisterErrorState(
            registerModel!.message));
      }
    }).catchError((error) {
      emit(RegisterErrorState(error.toString()));
    });
  }
}