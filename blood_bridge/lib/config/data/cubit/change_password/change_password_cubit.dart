import 'package:bloc/bloc.dart';
import 'package:blood_bridge/config/data/api/changepass.dart';
import 'package:blood_bridge/config/data/models/changepass_model.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

part 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  final ChangePasswordService service = ChangePasswordService();
  final Connectivity _connectivity = Connectivity();

  ChangePasswordCubit() : super(ChangePasswordInitial());

  Future<void> changePassword(ChangePasswordModel model) async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(ChangePasswordFailure('No internet connection'));
        return;
      }

      emit(ChangePasswordLoading());

      await service.changePassword(model);
      emit(ChangePasswordSuccess());
    } catch (e) {
      emit(ChangePasswordFailure(e.toString()));
    }
  }
}
