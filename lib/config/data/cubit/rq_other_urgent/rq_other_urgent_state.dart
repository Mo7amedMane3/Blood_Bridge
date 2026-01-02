part of 'rq_other_urgent_cubit.dart';

@immutable
sealed class RqOtherUrgentState {}

final class RqOtherUrgentInitial extends RqOtherUrgentState {}

class RqOtherUrgentLoading extends RqOtherUrgentState {}

class RqOtherUrgentSuccess extends RqOtherUrgentState {}

class RqOtherUrgentFailure extends RqOtherUrgentState {
  final String error;
  RqOtherUrgentFailure(this.error);
}
