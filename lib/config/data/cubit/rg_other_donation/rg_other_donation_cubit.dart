import 'package:bloc/bloc.dart';
import 'package:blood_bridge/components/location.dart';
import 'package:blood_bridge/config/data/api/rg_other_donation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:meta/meta.dart';

part 'rg_other_donation_state.dart';

class RgOtherDonationCubit extends Cubit<RgOtherDonationState> {
  final RgOtherDonation _donationApi = RgOtherDonation();
  final Connectivity _connectivity = Connectivity();
  RgOtherDonationCubit() : super(RgOtherDonationInitial());
  Future<void> submitDonation(
      String reason,
      int quantity,
      appointment,
      String patientName,
      String gender,
      String bloodType,
      String phone,
      hospital,
      int age) async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(RgOtherDonationFailure('No internet connection'));
        return;
      }

      emit(RgOtherDonationLoading());

      final position = await LocationService.getCurrentLocation();

      final donationData = {
        "patientName": patientName,
        "age": age,
        "gender": gender,
        "phone": phone,
        "bloodType": bloodType,
        'reason': reason,
        'quantity': quantity,
        'appointment': appointment,
        "hospitalName": hospital,
        'latitude': position.latitude.toString(),
        'longitude': position.longitude.toString(),
      };

      await _donationApi.createDonation(donationData);
      emit(RgOtherDonationSuccess());
    } catch (e) {
      emit(RgOtherDonationFailure(e.toString()));
    }
  }
}
