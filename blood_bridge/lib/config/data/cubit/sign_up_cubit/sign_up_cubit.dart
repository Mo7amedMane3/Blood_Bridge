import 'package:blood_bridge/components/location.dart';
import 'package:blood_bridge/config/data/api/sing_up_api.dart';
import 'package:blood_bridge/config/data/models/sign_up_model.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SingUpApi _authService = SingUpApi();
  final Connectivity _connectivity = Connectivity();

  SignUpCubit() : super(SignUpInitial());

  Future<void> signUp(SignUpModel user) async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(SignUpFailure('No internet connection'));
        return;
      }
      emit(SignUpLoading());

      // Add location to existing user model
      final position = await LocationService.getCurrentLocation();
      final userWithLocation = user.copyWith(
        latitude: position.latitude,
        longitude: position.longitude,
      );

      await _authService.signUp(userWithLocation);
      emit(SignUpSuccess());
    } catch (e) {
      emit(SignUpFailure(e.toString()));
    }
  }
}
