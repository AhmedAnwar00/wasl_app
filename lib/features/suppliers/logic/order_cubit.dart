import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../core/services/dio_helper.dart';
import 'order_state.dart';
import '../data/order_request_model.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderInitial());

  Future<void> createOrder(OrderRequestModel model) async {
    emit(CreateOrderLoading());

    try {
      final response = await DioHelper.postData(
        url: ApiConstants.createOrder,
        data: model.toJson(),
        token: DioHelper.savedToken,
      );

      if (response.data["succeeded"] == true) {
        emit(CreateOrderSuccess(response.data["data"]));
      } else {
        emit(CreateOrderError(response.data["message"]));
      }

    } catch (e) {

      print("ERROR 👉 ${e.toString()}");

      emit(CreateOrderError(e.toString()));
    }
  }
}