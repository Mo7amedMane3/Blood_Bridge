part of 'send_verification_code_cubit.dart';

@immutable
sealed class SendVerificationCodeState {}

final class SendVerificationCodeInitial extends SendVerificationCodeState {}

class SendVerificationCodeLoading extends SendVerificationCodeState {
  final int remainingTime; // Remaining cooldown time in seconds

  SendVerificationCodeLoading(this.remainingTime);
}

class SendVerificationCodeSuccess extends SendVerificationCodeState {}

class Preloadigstate extends SendVerificationCodeState {}

class SendVerificationCodeFailure extends SendVerificationCodeState {
  final String error;

  SendVerificationCodeFailure(this.error);
}
