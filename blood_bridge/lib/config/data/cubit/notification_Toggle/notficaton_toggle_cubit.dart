import 'package:bloc/bloc.dart';
import 'package:blood_bridge/config/data/api/notification_Toggle.dart';

part 'notficaton_toggle_state.dart';

class NotificationToggleCubit extends Cubit<NotificationToggleState> {
  final NotificationToggleApi apiClient = NotificationToggleApi();

  NotificationToggleCubit() : super(NotificationToggleInitial());

  Future<void> toggleNotification(bool value) async {
    emit(NotificationToggleLoading());

    try {
      final newValue = await apiClient.putNotificationStatus(value);
      emit(NotificationToggleSuccess(newValue));
    } catch (e) {
      emit(NotificationToggleError(e.toString()));
    }
  }
}
