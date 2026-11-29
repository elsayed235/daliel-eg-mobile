part of 'notifications_imports.dart';

@RoutePage(name: "NotificationsRoute")
class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  late NotificationsController controller = NotificationsController();
  bool _wasVisible = false;

  @override
  void initState() {
    controller.getNotifications(context);
    super.initState();
  }

  /// Clears the unread badge whenever this tab becomes visible. Replaces a
  /// Timer that reset the count every 500 ms for as long as the tab existed.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final visible = TickerMode.of(context);
    if (visible && !_wasVisible) {
      context.read<NotificationsCubit>().onUpdateCount(0);
    }
    _wasVisible = visible;
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.select<DeviceCubit, bool>((c) => c.state.model.auth);
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        centerTitle: false,
        title: Text(Translate.of(context).notifications, style: AppTextStyle.s24_w700(color: colors.ink)),
        actions: [
          if (auth)
            // Rebuilds with the list, so the action appears and disappears
            // with the unread count instead of going stale.
            BlocBuilder<GetNotifications, RequesterState<List<NotifyModel>>>(
              bloc: controller.userNotificationsRequester,
              builder: (context, state) {
                if (controller.unreadCount == 0) return const SizedBox.shrink();
                return TextButton(
                  onPressed: () => controller.markAllAsRead(context),
                  child: Text(
                    Translate.of(context).notify_mark_all_read,
                    style: AppTextStyle.s12_w500(color: colors.primaryDeep),
                  ),
                );
              },
            ),
        ],
      ),
      body: !auth
          ? EmptyStateView(
              icon: AppIcons.bell,
              title: Translate.of(context).loginForContinue,
              message: Translate.of(context).notifications_guest_msg,
              actionLabel: Translate.of(context).visLogin,
              onAction: () => AutoRouter.of(context).push(ProfileRoute(forLogin: true)),
            )
          : RefreshIndicator(
              color: colors.primary,
              onRefresh: () => controller.refresh(context),
              child: RequesterConsumer<List<NotifyModel>>(
                requester: controller.userNotificationsRequester,
                loadingBuilder: (context) => ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  itemCount: 8,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) => const LoadingNotifyItem(),
                ),
                failureBuilder: (context, error, callback) => ListView(
                  children: [const SizedBox(height: 24), EmptyStateView.error(onRetry: callback)],
                ),
                successBuilder: (context, data, isLoading) {
                  if (data.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(height: MediaQuery.sizeOf(context).height * 0.15),
                        EmptyStateView(
                          icon: AppIcons.bell,
                          title: Translate.of(context).noNotifications,
                          message: Translate.of(context).notifications_empty_msg,
                        ),
                      ],
                    );
                  }
                  return ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 140),
                    itemCount: data.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) => NotificationsItem(
                      model: data[index],
                      onTap: () => controller.onTap(context, data[index]),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
