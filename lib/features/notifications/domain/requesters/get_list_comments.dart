import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/notifications/data/models/notify_model/notify_model.dart';
import 'package:flutter_tdd/features/notifications/domain/repository/notifications_repository.dart';

class GetNotifications extends Requester<List<NotifyModel>> {
  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<NotificationsRepository>().getNotifications(fromRemote);
    result.when(
      isSuccess: (data) {
        successState(data!);
      },
      isError: (error) {
        failedState(
          error,
              () => request(fromRemote: fromRemote),
        );
      },
    );
  }

  void setLoadingState() {
    loadingState();
  }
}
