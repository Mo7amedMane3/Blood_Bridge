part of 'rq_me_urgent_cubit.dart';

@immutable
sealed class RqMeUrgentState {}

final class RqMeUrgentInitial extends RqMeUrgentState {}

class RqMeUrgenLoading extends RqMeUrgentState {}

class RqMeUrgenSuccess extends RqMeUrgentState {}

class RqMeUrgenFailure extends RqMeUrgentState {
  final String error;
  RqMeUrgenFailure(this.error);
}
