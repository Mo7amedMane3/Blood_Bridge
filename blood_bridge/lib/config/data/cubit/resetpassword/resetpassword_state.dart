part of 'resetpassword_cubit.dart';

@immutable
sealed class ResetpasswordState {}

final class ResetpasswordInitial extends ResetpasswordState {}

class ResetpasswordLoading extends ResetpasswordState {}

class ResetpasswordSuccess extends ResetpasswordState {}

class ResetpasswordFailure extends ResetpasswordState {
  final String error;

  ResetpasswordFailure(this.error);
}
