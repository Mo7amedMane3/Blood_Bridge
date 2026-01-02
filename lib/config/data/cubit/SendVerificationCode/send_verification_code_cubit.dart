import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:blood_bridge/config/data/api/send_verification_code_api.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'package:meta/meta.dart';

part 'send_verification_code_state.dart';

class SendVerificationCodeCubit extends Cubit<SendVerificationCodeState> {
  final SendVerificationCodeApi _authService = SendVerificationCodeApi();
  Timer? _cooldownTimer;
  int _cooldownTime = 90;
  final Connectivity _connectivity = Connectivity();
  SendVerificationCodeCubit() : super(SendVerificationCodeInitial());

  Future<void> sendVerificationCode(String email) async {
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      emit(SendVerificationCodeFailure('No internet connection'));
      return;
    }
    emit(Preloadigstate());
    try {
      await _authService.send(email);
      emit(SendVerificationCodeSuccess());
    } catch (e) {
      emit(SendVerificationCodeFailure(e.toString()));
    }
  }

  void startCooldown() {
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_cooldownTime > 0) {
        _cooldownTime--;
        emit(SendVerificationCodeLoading(_cooldownTime));
      } else {
        _cooldownTimer?.cancel();
        _cooldownTime = 90;
        emit(SendVerificationCodeInitial());
      }
    });
  }

  void dispose() {
    _cooldownTimer?.cancel();
  }
}
