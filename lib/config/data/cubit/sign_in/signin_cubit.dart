import 'package:bloc/bloc.dart';
import 'package:blood_bridge/config/data/api/sign_in_api.dart';
import 'package:blood_bridge/config/firebase/notifcation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'signin_state.dart';

class SigninCubit extends Cubit<SigninState> {
  final SignInApi _authService = SignInApi();
  final Connectivity _connectivity = Connectivity();
  SigninCubit() : super(SigninInitial());
  Future<void> login(String email, String password) async {
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      emit(SigninFailure('No internet connection'));
      return;
    }
    emit(SigninLoading());
    try {
      final token = await _authService.login(email, password);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);
      final notificationService = FirebaseNotificationService();

      await notificationService.initialize();
      emit(SigninSuccess(token));
    } catch (e) {
      emit(SigninFailure(e.toString()));
    }
  }
}
