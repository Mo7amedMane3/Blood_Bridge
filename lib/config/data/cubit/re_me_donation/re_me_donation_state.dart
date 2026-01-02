part of 're_me_donation_cubit.dart';

@immutable
sealed class ReMeDonationState {}

final class ReMeDonationInitial extends ReMeDonationState {}

class ReMeDonationLoading extends ReMeDonationState {}

class ReMeDonationSuccess extends ReMeDonationState {}

class ReMeDonationFailure extends ReMeDonationState {
  final String error;
  ReMeDonationFailure(this.error);
}
