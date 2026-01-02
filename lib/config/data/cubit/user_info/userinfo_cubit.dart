import 'package:blood_bridge/config/data/api/user_info_api.dart';
import 'package:blood_bridge/config/data/models/user_info_model.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'userinfo_state.dart';

class UserinfoCubit extends Cubit<UserinfoState> {
  final UserInfoApi _authService = UserInfoApi();
  UserInfoModel? user;
  final Connectivity _connectivity = Connectivity();
  static UserinfoCubit get(context) => BlocProvider.of(context);
  UserinfoCubit() : super(UserinfoInitial());
  Future<void> fetchUser() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      emit(UserFailure('No internet connection'));
      return;
    }
    emit(UserLoading());
    try {
      user = await _authService.fetchUserData();

      emit(UserSuccess(user!));
    } catch (e) {
      emit(UserFailure(e.toString()));
    }
  }
}
