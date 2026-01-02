part of 'userinfo_cubit.dart';

@immutable
sealed class UserinfoState {}

final class UserinfoInitial extends UserinfoState {}

class UserLoading extends UserinfoState {}

class UserSuccess extends UserinfoState {
  final UserInfoModel user;

  UserSuccess(this.user);
}

class UserFailure extends UserinfoState {
  final String error;

  UserFailure(this.error);
}
