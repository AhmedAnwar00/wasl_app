import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/dio_helper.dart';
import '../model/delete_product_model.dart';
import 'delete_product_states.dart';

class DeleteProductCubit
    extends Cubit<DeleteProductStates> {
  DeleteProductCubit()
      : super(
    DeleteProductInitialState(),
  );

  static DeleteProductCubit get(
      BuildContext context) =>
      BlocProvider.of(context);

  DeleteProductModel?
  deleteProductModel;

  void deleteProduct({
    required String productId,
  }) {
    emit(
      DeleteProductLoadingState(),
    );

    DioHelper.deleteData(
      url: 'Product/$productId',
    ).then((value) {
      deleteProductModel =
          DeleteProductModel
              .fromJson(
              value.data);

      emit(
        DeleteProductSuccessState(
          deleteProductModel!
              .message!,
        ),
      );
    }).catchError((error) {
      emit(
        DeleteProductErrorState(
          error.toString(),
        ),
      );
    });
  }
}