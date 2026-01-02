import 'package:bloc/bloc.dart';
import 'package:blood_bridge/components/location.dart';
import 'package:blood_bridge/config/data/api/rg_me_donation_api.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:meta/meta.dart';

part 're_me_donation_state.dart';

class ReMeDonationCubit extends Cubit<ReMeDonationState> {
  final RgMeDonationApi _donationApi = RgMeDonationApi();
  final Connectivity _connectivity = Connectivity();

  ReMeDonationCubit() : super(ReMeDonationInitial());

  Future<void> submitDonation(
      String reason, int quantity, appointment, hospital) async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(ReMeDonationFailure('No internet connection'));
        return;
      }

      emit(ReMeDonationLoading());

      final position = await LocationService.getCurrentLocation();

      final donationData = {
        'reason': reason,
        'quantity': quantity,
        'appointment': appointment,
        'latitude': position.latitude.toString(),
        'longitude': position.longitude.toString(),
        "hospitalName": hospital,
      };

      await _donationApi.createDonation(donationData);
      emit(ReMeDonationSuccess());
    } catch (e) {
      emit(ReMeDonationFailure(e.toString()));
    }
  }
}
