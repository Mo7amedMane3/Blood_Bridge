// lib/config/data/cubit/edit_user_state.dart
part of 'edit_user_cubit.dart';

abstract class EditUserState {}

class EditUserInitial extends EditUserState {}

class EditUserLoading extends EditUserState {}

class EditUserSuccess extends EditUserState {}

class EditUserFailure extends EditUserState {
  final String error;
  EditUserFailure(this.error);
}
