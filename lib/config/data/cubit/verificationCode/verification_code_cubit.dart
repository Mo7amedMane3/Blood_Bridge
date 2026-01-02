import 'package:bloc/bloc.dart';
import 'package:blood_bridge/config/data/api/verificationCode.api.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:meta/meta.dart';

part 'verification_code_state.dart';

class VerificationCodeCubit extends Cubit<VerificationCodeState> {
  final VerificationCodeApi _authService = VerificationCodeApi();
  final Connectivity _connectivity = Connectivity();
  VerificationCodeCubit() : super(VerificationCodeInitial());

  Future<void> sendVerificationCode(String email, String code) async {
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      emit(VerificationCodeFailure('No internet connection'));
      return;
    }
    emit(VerificationCodeLoading());

    try {
      await _authService.send(email, code);
      emit(VerificationSuccess());
    } catch (e) {
      emit(VerificationCodeFailure(e.toString()));
    }
  }
}
