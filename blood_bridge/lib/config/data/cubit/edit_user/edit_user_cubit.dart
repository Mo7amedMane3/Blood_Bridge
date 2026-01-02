// lib/config/data/cubit/edit_user_cubit.dart
import 'package:blood_bridge/config/data/api/change_user_info.dart';
import 'package:blood_bridge/config/data/models/edit_info_model.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'edit_user_state.dart';

class EditUserCubit extends Cubit<EditUserState> {
  final EditUserService _apiService = EditUserService();
  final Connectivity _connectivity = Connectivity();

  EditUserCubit() : super(EditUserInitial());

  Future<void> updateUserInfo(EditInfoModel model) async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(EditUserFailure('No internet connection'));
        return;
      }
      emit(EditUserLoading());

      await _apiService.updateUserInfo(model);
      emit(EditUserSuccess());
    } catch (e) {
      emit(EditUserFailure(e.toString()));
    }
  }
}
