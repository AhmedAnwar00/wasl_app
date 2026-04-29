import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/cache_helper.dart';
import '../../../../core/services/dio_helper.dart';
import '../data/order_details_model.dart';
import 'order_details_states.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit() : super(OrderDetailsInitial());

  static OrderDetailsCubit get(context) => BlocProvider.of(context);

  Future<void> getOrderDetails(String orderId) async {
    emit(OrderDetailsLoading());

    try {
      String token = CacheHelper.getData(key: 'token') ?? '';

      print(token);

      final response = await DioHelper.getData(
        url: 'Order/$orderId',
        token: token,
      );

      final model = OrderDetailsModel.fromJson(response.data);

      emit(OrderDetailsSuccess(model));
    } catch (e) {
      emit(OrderDetailsError(e.toString()));
    }
  }
}