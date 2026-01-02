import 'package:bloc/bloc.dart';
import 'package:blood_bridge/components/location.dart';
import 'package:blood_bridge/config/data/api/rq_other_urgent.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:meta/meta.dart';

part 'rq_other_urgent_state.dart';

class RqOtherUrgentCubit extends Cubit<RqOtherUrgentState> {
  final RqOtherUrgent _donationApi = RqOtherUrgent();
  final Connectivity _connectivity = Connectivity();
  RqOtherUrgentCubit() : super(RqOtherUrgentInitial());
  Future<void> submitDonation({patientName, bloodType, phone, hospital}) async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(RqOtherUrgentFailure('No internet connection'));
        return;
      }

      emit(RqOtherUrgentLoading());

      final position = await LocationService.getCurrentLocation();

      final donationData = {
        "patientName": patientName,
        "phone": phone,
        "bloodType": bloodType,
        'latitude': position.latitude.toString(),
        'longitude': position.longitude.toString(),
        "hospitalName": hospital,
      };

      await _donationApi.createDonation(donationData);
      emit(RqOtherUrgentSuccess());
    } catch (e) {
      emit(RqOtherUrgentFailure(e.toString()));
    }
  }
}
