part of 'signin_cubit.dart';

@immutable
sealed class SigninState {}

final class SigninInitial extends SigninState {}

class SigninLoading extends SigninState {}

class SigninSuccess extends SigninState {
  final String token;

  SigninSuccess(this.token);
}

class SigninFailure extends SigninState {
  final String error;

  SigninFailure(this.error);
}
