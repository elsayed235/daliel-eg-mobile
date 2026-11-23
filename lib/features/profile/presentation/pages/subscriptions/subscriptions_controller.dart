part of 'subscriptions_imports.dart';
class SubscriptionsController {
  GetSubscriptionsRequester subscriptionsRequester = GetSubscriptionsRequester();

  void getSubscriptions() {
    subscriptionsRequester.setLoadingState();
    subscriptionsRequester.request(fromRemote: true);
    subscriptionsRequester.request();
  }
}