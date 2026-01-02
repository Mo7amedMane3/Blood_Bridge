part of 'notficaton_toggle_cubit.dart';

abstract class NotificationToggleState {
  const NotificationToggleState();
}

class NotificationToggleInitial extends NotificationToggleState {}

class NotificationToggleLoading extends NotificationToggleState {}

class NotificationToggleSuccess extends NotificationToggleState {
  final bool currentValue;
  const NotificationToggleSuccess(this.currentValue);
}

class NotificationToggleUpdating extends NotificationToggleState {
  final bool currentValue;
  const NotificationToggleUpdating(this.currentValue);
}

class NotificationToggleError extends NotificationToggleState {
  final String message;
  const NotificationToggleError(this.message);
}
