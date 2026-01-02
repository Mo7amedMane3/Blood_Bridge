part of 'bloodreques_cubit.dart';

@immutable
sealed class BloodRequestState {}

final class BloodRequesInitial extends BloodRequestState {}

class BloodRequestLoading extends BloodRequestState {}

class BloodRequestLoaded extends BloodRequestState {
  final List<BloodRequestModel> requests;
  BloodRequestLoaded(this.requests);
}

class BloodRequestError extends BloodRequestState {
  final String error;
  BloodRequestError(this.error);
}
