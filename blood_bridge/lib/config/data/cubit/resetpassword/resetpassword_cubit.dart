import 'package:bloc/bloc.dart';
import 'package:blood_bridge/config/data/api/resetpassword.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:meta/meta.dart';

part 'resetpassword_state.dart';

class ResetpasswordCubit extends Cubit<ResetpasswordState> {
  ResetpasswordCubit() : super(ResetpasswordInitial());
  final Resetpassword _authService = Resetpassword();
  final Connectivity _connectivity = Connectivity();
  Future<void> resetpassword(
      String email, String password, String confirmPassword) async {
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      emit(ResetpasswordFailure('No internet connection'));
      return;
    }
    emit(ResetpasswordLoading());

    try {
      await _authService.send(email, password, confirmPassword);
      emit(ResetpasswordSuccess());
    } catch (e) {
      emit(ResetpasswordFailure(e.toString()));
    }
  }
}
