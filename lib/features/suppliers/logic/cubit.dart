import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/services/cache_helper.dart';
import '../../../core/services/dio_helper.dart';
import '../data/supplier_model.dart';
import 'states.dart';

class SupplierCubit extends Cubit<SupplierStates> {
  SupplierCubit() : super(SupplierInitialState());

  static SupplierCubit get(BuildContext context) =>
      BlocProvider.of(context);

  SupplierModel? supplierModel;

  String? selectedSupplierName;
  String? selectedSupplierId;

  void getSuppliers() {
    print(CacheHelper.getData(key: 'token'));

    emit(SupplierLoadingState());

    DioHelper.getData(
      url: ApiConstants.getApprovedSuppliers,
      token: CacheHelper.getData(key: 'token'),
    ).then((value) {
      supplierModel =
          SupplierModel.fromJson(
            value.data,
          );

      if (supplierModel!
          .listOfData.isNotEmpty) {
        selectedSupplierName =
            supplierModel!
                .listOfData[0]
                .businessName;

        selectedSupplierId =
            supplierModel!
                .listOfData[0]
                .supplierId;
      }

      emit(SupplierSuccessState());
    }).catchError((error) {
      if (error is DioException) {
        if (error.response != null &&
            error.response!.data
            is Map) {
          emit(
            SupplierErrorState(
              error.response!
                  .data['message'] ??
                  'حدث خطأ',
            ),
          );
        } else {
          emit(
            SupplierErrorState(
              error.message ??
                  'حدث خطأ',
            ),
          );
        }
      } else {
        emit(
          SupplierErrorState(
            error.toString(),
          ),
        );
      }
    });
  }

  void changeSupplier(
      String name) {
    selectedSupplierName = name;

    final supplier =
    supplierModel!.listOfData
        .firstWhere(
          (element) =>
      element.businessName ==
          name,
    );

    selectedSupplierId =
        supplier.supplierId;

    emit(
      ChangeSelectedSupplierState(),
    );
  }
}