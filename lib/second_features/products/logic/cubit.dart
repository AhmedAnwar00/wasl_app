import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/second_features/products/logic/states.dart';
import '../../../../../core/services/dio_helper.dart';
import '../model/product_model.dart';


class MyProductsCubit extends Cubit<MyProductsStates> {
  MyProductsCubit() : super(MyProductsInitialState());

  static MyProductsCubit get(BuildContext context) =>
      BlocProvider.of(context);

  ProductModel? productModel;

  void getProducts() {
    emit(MyProductsLoadingState());

    DioHelper.getData(
      url: 'Product',
    ).then((value) {
      productModel = ProductModel.fromJson(value.data);

      emit(MyProductsSuccessState());
    }).catchError((error) {
      emit(MyProductsErrorState(error.toString()));
    });
  }
}