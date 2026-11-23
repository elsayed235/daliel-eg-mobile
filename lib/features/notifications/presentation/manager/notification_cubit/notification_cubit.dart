import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'notification_state.dart';

class NotificationsCubit extends Cubit<NotificationState> {
  NotificationsCubit() : super(const NotificationInitial());

  void onUpdateCount(int count) {
    emit(CountUpdateState(count));
  }
}
