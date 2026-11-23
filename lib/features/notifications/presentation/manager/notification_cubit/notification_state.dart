part of "notification_cubit.dart";

@immutable
abstract class NotificationState {
  final int count;

  const NotificationState(this.count);
}

class NotificationInitial extends NotificationState {
  const NotificationInitial() : super(0);
}

class CountUpdateState extends NotificationState {
  const CountUpdateState(int count) : super(count);
}
