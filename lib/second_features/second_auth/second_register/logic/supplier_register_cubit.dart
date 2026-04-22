import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/dio_helper.dart';
import '../model/supplier_register_model.dart';
import 'supplier_register_states.dart';

class SupplierRegisterCubit
    extends Cubit<SupplierRegisterStates> {
  SupplierRegisterCubit()
      : super(
    SupplierRegisterInitialState(),
  );

  static SupplierRegisterCubit get(
      BuildContext context,
      ) =>
      BlocProvider.of(context);

  SupplierRegisterModel?
  supplierRegisterModel;

  List<String> selectedActivities =
  [];

  void changeActivity(
      String value) {
    if (selectedActivities
        .contains(value)) {
      selectedActivities
          .remove(value);
    } else {
      selectedActivities
          .add(value);
    }

    emit(ChangeActivityState());
  }

  String getActivityType() {
    if (selectedActivities
        .isEmpty) {
      return "Fabrics";
    }

    switch (selectedActivities[0]) {
      case "أقمشة":
        return "Fabrics";

      case "ملابس جاهزة":
        return "ReadyMadeClothes";

      case "ملابس رجالية":
        return "MensClothes";

      case "ملابس تقليدية":
        return "TraditionalClothes";

      case "اكسسوارات":
        return "Accessories";

      default:
        return "Fabrics";
    }
  }

  void registerSupplier({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String confirmPassword,
    required String city,
    required String description,
  }) {
    emit(
      SupplierRegisterLoadingState(),
    );

    DioHelper.postData(
      url:
      'Authentication/register',
      data: {
        "email": email,
        "password": password,
        "confirmPassword":
        confirmPassword,
        "role": "Supplier",
        "businessName": name,
        "phoneNumber": phone,
        "activityType":
        getActivityType(),
        "city": city,
        "businessDescription":
        description,
      },
    ).then((value) {
      supplierRegisterModel =
          SupplierRegisterModel
              .fromJson(
            value.data,
          );

      emit(
        SupplierRegisterSuccessState(
          supplierRegisterModel!
              .message,
        ),
      );
    }).catchError((error) {
      if (error
      is DioException) {
        print(
            error.response?.data);

        emit(
          SupplierRegisterErrorState(
            error.response
                ?.data[
            'message'] ??
                'حدث خطأ',
          ),
        );
      } else {
        emit(
          SupplierRegisterErrorState(
            error.toString(),
          ),
        );
      }
    });
  }
}