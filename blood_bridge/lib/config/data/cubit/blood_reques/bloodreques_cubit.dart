import 'package:blood_bridge/config/data/api/blood_request.dart';
import 'package:blood_bridge/config/data/models/blood_requests.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:meta/meta.dart';

part 'bloodreques_state.dart';

class BloodRequestCubit extends Cubit<BloodRequestState> {
  final BloodRequestApi _api = BloodRequestApi();
  final Connectivity _connectivity = Connectivity();
  static BloodRequestCubit get(context) => BlocProvider.of(context);
  dynamic requests;
  BloodRequestCubit() : super(BloodRequesInitial());

  Future<void> fetchRequests() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      emit(BloodRequestError('No internet connection'));
      return;
    }

    emit(BloodRequestLoading());

    try {
      requests = await _api.getBloodRequests();
      emit(BloodRequestLoaded(requests));
    } catch (e) {
      emit(BloodRequestError(e.toString()));
    }
  }
}
