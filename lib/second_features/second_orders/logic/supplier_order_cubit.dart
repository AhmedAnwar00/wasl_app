import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/second_features/second_orders/logic/supplier_order_states.dart';

import '../../../../core/services/cache_helper.dart';
import '../../../../core/services/dio_helper.dart';
import '../data/supplier_order_model.dart';


class SupplierOrdersCubit
    extends Cubit<SupplierOrdersStates> {
  SupplierOrdersCubit()
      : super(
    SupplierOrdersInitialState(),
  );

  static SupplierOrdersCubit get(
      context) =>
      BlocProvider.of(context);

  SupplierOrdersModel?
  supplierOrdersModel;

  List<OrderData> allOrders = [];
  List<OrderData> pendingOrders = [];
  List<OrderData> currentOrders = [];
  List<OrderData> completedOrders = [];

  int currentTab = 0;

  void changeTab(int index) {
    currentTab = index;
    emit(ChangeOrdersTabState());
  }

  void getAllOrders() {
    emit(
      SupplierOrdersLoadingState(),
    );

    DioHelper.getData(
      url: 'Supplier/orders',
      token: CacheHelper.getData(
        key: 'token',
      ),
    ).then((value) {
      supplierOrdersModel =
          SupplierOrdersModel.fromJson(
            value.data,
          );

      allOrders =
          supplierOrdersModel?.data ??
              [];

      filterOrders();

      emit(
        SupplierOrdersSuccessState(),
      );
    }).catchError((error) {
      if (error is DioException) {
        emit(
          SupplierOrdersErrorState(
            error.response
                ?.data['message'] ??
                'حدث خطأ',
          ),
        );
      } else {
        emit(
          SupplierOrdersErrorState(
            error.toString(),
          ),
        );
      }
    });
  }

  void filterOrders() {
    pendingOrders =
        allOrders
            .where(
              (element) =>
          element.status ==
              'Pending',
        )
            .toList();

    currentOrders =
        allOrders
            .where(
              (element) =>
          element.status ==
              'Accepted' ||
              element.status ==
                  'Processing' ||
              element.status ==
                  'Shipping',
        )
            .toList();

    completedOrders =
        allOrders
            .where(
              (element) =>
          element.status ==
              'Completed' ||
              element.status ==
                  'Delivered',
        )
            .toList();
  }

  List<OrderData> getCurrentList() {
    if (currentTab == 0) {
      return pendingOrders;
    } else if (currentTab == 1) {
      return currentOrders;
    } else {
      return completedOrders;
    }
  }
}