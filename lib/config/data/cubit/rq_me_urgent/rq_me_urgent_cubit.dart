import 'package:bloc/bloc.dart';
import 'package:blood_bridge/components/location.dart';
import 'package:blood_bridge/config/data/api/rq_me_urgent.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:meta/meta.dart';

part 'rq_me_urgent_state.dart';

class RqMeUrgentCubit extends Cubit<RqMeUrgentState> {
  final RqMeUrgent _donationApi = RqMeUrgent();
  final Connectivity _connectivity = Connectivity();

  RqMeUrgentCubit() : super(RqMeUrgentInitial());

  Future<void> submitDonation(hospital) async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(RqMeUrgenFailure('No internet connection'));
        return;
      }

      emit(RqMeUrgenLoading());

      final position = await LocationService.getCurrentLocation();

      final donationData = {
        'latitude': position.latitude.toString(),
        'longitude': position.longitude.toString(),
        "hospitalName": hospital,
      };

      await _donationApi.createDonation(donationData);
      emit(RqMeUrgenSuccess());
    } catch (e) {
      emit(RqMeUrgenFailure(e.toString()));
    }
  }
}
