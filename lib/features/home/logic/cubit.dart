import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/services/cache_helper.dart';
import '../../../core/services/dio_helper.dart';
import '../data/profile_model.dart';
import 'states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(BuildContext context) =>
      BlocProvider.of(context);

  ProfileModel? profileModel;

  void getProfile() {
    emit(HomeLoadingState());

    DioHelper.getData(
      url: ApiConstants.getProfile,
      token: CacheHelper.getData(key: 'token'),
    ).then((value) {
      profileModel =
          ProfileModel.fromJson(value.data);

      emit(HomeSuccessState());
    }).catchError((error) {
      if (error is DioException) {
        emit(
          HomeErrorState(
            error.response?.data['message'] ??
                'حدث خطأ ما',
          ),
        );
      } else {
        emit(HomeErrorState(error.toString()));
      }
    });
  }
}