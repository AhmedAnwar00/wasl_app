import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/dio_helper.dart';
import '../model/product_add_model.dart';
import 'product_add_states.dart';

class ProductAddCubit extends Cubit<ProductAddStates> {
  ProductAddCubit() : super(ProductAddInitialState());

  static ProductAddCubit get(BuildContext context) =>
      BlocProvider.of(context);

  ProductAddModel? productAddModel;

  void addProduct({
    required String name,
    required String description,
    required int availableQuantity,
    required int minimumOrder,
    required String activityType,
    required double price,
  }) {
    emit(ProductAddLoadingState());

    DioHelper.postData(
      url: 'Product/addProduct',
      data: {
        "name": name,
        "description": description,
        "availableQuantity": availableQuantity,
        "minimumOrder": minimumOrder,
        "activityType": activityType,
        "price": price,
        "isAvailable": true,
      },
    ).then((value) {
      productAddModel =
          ProductAddModel.fromJson(value.data);

      emit(
        ProductAddSuccessState(
          productAddModel!.message!,
        ),
      );
    }).catchError((error) {
      emit(
        ProductAddErrorState(
          error.toString(),
        ),
      );
    });
  }
}