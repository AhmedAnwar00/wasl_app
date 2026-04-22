import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/dio_helper.dart';
import '../model/update_product_model.dart';
import 'update_product_states.dart';

class UpdateProductCubit
    extends Cubit<UpdateProductStates> {
  UpdateProductCubit()
      : super(UpdateProductInitialState());

  static UpdateProductCubit get(
      BuildContext context) =>
      BlocProvider.of(context);

  UpdateProductModel?
  updateProductModel;

  void updateProduct({
    required String productId,
    required double price,
    required int availableQuantity,
    required int minimumOrder,
  }) {
    emit(UpdateProductLoadingState());

    DioHelper.putData(
      url: 'Product',
      data: {
        "productId": productId,
        "price": price,
        "availableQuantity":
        availableQuantity,
        "minimumOrder":
        minimumOrder,
      },
    ).then((value) {
      updateProductModel =
          UpdateProductModel.fromJson(
              value.data);

      emit(
        UpdateProductSuccessState(
          updateProductModel!
              .message!,
        ),
      );
    }).catchError((error) {
      emit(
        UpdateProductErrorState(
          error.toString(),
        ),
      );
    });
  }
}