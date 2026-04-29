import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/second_features/second_profile/logic/profile_state.dart';
import '../../../../core/services/cache_helper.dart';
import '../../../../core/services/dio_helper.dart';
import '../data/supplier_profile_model.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  static ProfileCubit get(context) => BlocProvider.of(context);

  Future<void> getProfile() async {
    emit(ProfileLoading());

    try {
      String token = CacheHelper.getData(key: 'token') ?? '';

      final response = await DioHelper.getData(
        url: 'Account/Get-Profile',
        token: token,
      );

      final model = SupplierProfileModel .fromJson(response.data);

      emit(ProfileSuccess(model));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}