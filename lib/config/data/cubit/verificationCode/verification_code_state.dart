part of 'verification_code_cubit.dart';

@immutable
sealed class VerificationCodeState {}

final class VerificationCodeInitial extends VerificationCodeState {}

class VerificationCodeLoading extends VerificationCodeState {}

class VerificationSuccess extends VerificationCodeState {}

class VerificationCodeFailure extends VerificationCodeState {
  final String error;

  VerificationCodeFailure(this.error);
}
