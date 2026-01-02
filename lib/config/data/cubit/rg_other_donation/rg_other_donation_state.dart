part of 'rg_other_donation_cubit.dart';

@immutable
sealed class RgOtherDonationState {}

final class RgOtherDonationInitial extends RgOtherDonationState {}

class RgOtherDonationLoading extends RgOtherDonationState {}

class RgOtherDonationSuccess extends RgOtherDonationState {}

class RgOtherDonationFailure extends RgOtherDonationState {
  final String error;
  RgOtherDonationFailure(this.error);
}
