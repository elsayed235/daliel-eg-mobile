part of 'notifications_imports.dart';

@RoutePage(name: "NotificationsRoute")
class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  late NotificationsController controller = NotificationsController();
  late Timer timer;

  @override
  void initState() {
    controller.getNotifications(context);
    context.read<NotificationsCubit>().onUpdateCount(0);
    timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      context.read<NotificationsCubit>().onUpdateCount(0);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var auth = context.read<DeviceCubit>().state.model.auth;
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: DefaultAppBar(
          title: Translate.of(context).notifications,
          havePob: false,
        ),
        body: Visibility(
          visible: auth,
          replacement: Center(
            child: Text(
              Translate.s.loginForContinue,
              textAlign: TextAlign.start,
              style: AppTextStyle.s16_w400(color: context.colors.textColor),
            ),
          ),
          child: RequesterConsumer<List<NotifyModel>>(
            requester: controller.userNotificationsRequester,
            loadingBuilder: (context) {
              return ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                itemCount: 15,
                itemBuilder: (context, index) => const LoadingNotifyItem(),
              );
            },
            failureBuilder: (context, error, callback) {
              return MyPlacesErrorBuilder(
                error: error.message,
                onPressed: () => controller.getNotifications(context),
              );
            },
            successBuilder: (context, data, isLoading) {
              return RefreshIndicator(
                onRefresh: () async => controller.getNotifications(context),
                color: context.colors.primary,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  children: [
                    if (data.isNotEmpty)
                      ...List.generate(data.length, (index) {
                        return NotificationsItem(model: data[index]);
                      })
                    else
                      NotificationsEmptyWidget(controller: controller),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }
}
