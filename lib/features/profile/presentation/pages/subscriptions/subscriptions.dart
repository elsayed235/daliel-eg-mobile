part of 'subscriptions_imports.dart';

@RoutePage<bool>(name: 'SubscriptionsRouter')
class Subscriptions extends StatefulWidget {
  const Subscriptions({super.key});

  @override
  State<Subscriptions> createState() => _SubscriptionsState();
}

class _SubscriptionsState extends State<Subscriptions> {
  SubscriptionsController controller = SubscriptionsController();

  @override
  void initState() {
    controller.getSubscriptions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: Translate.of(context).mySubscriptions,
      ),
      body: RequesterConsumer<List<SubscriptionModel>>(
        requester: controller.subscriptionsRequester,
        failureBuilder: (context, error, callback) {
          return Center(
            child: Text(
              "Some Thing went Wrong",
              style: AppTextStyle.s12_w600(color: context.colors.black),
            ),
          );
        },
        successBuilder: (BuildContext context, List<SubscriptionModel> data, isLoading) {
          return Visibility(
            visible: data.isNotEmpty,
            replacement: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Res.emptyFolder,
                    color: context.colors.primary,
                    height: 100,
                    width: 100,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    Translate.of(context).noSubscriptions,
                    style: AppTextStyle.s16_w700(color: context.colors.primary),
                  ),
                ],
              ),
            ),
            child: ListView.builder(
              itemCount: data.length,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              itemBuilder: (context, index) => InkWell(
                onTap: () async {
                  await AutoRouter.of(context).push(
                    CatsPlacesRoute(
                      id: data[index].subCategory!.id,
                      name: data[index].getCatName,
                      isSubscribed: true,
                    ),
                  );
                  controller.subscriptionsRequester.request(fromRemote: true);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.white,
                    border: Border.all(color: context.colors.greyWhite.withOpacity(0.3)),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(2, 2),
                        color: context.colors.slightDeepGray.withOpacity(0.1),
                        blurRadius: 1,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            DateFormat('dd/MM/yyyy').format(data[index].createDate),
                            style: AppTextStyle.s12_w600(
                              color: Colors.grey.withOpacity(0.7),
                            ),
                          ),
                          AppIcon(
                            AppIcons.clock,
                            color: Colors.grey.withOpacity(0.7),
                            size: 20,
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            data[index].getCatName,
                            style: AppTextStyle.s12_w600(
                              color: context.colors.ink,
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
        loadingBuilder: (BuildContext context) {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            itemCount: 3,
            itemBuilder: (context, index) => const SubscriptionItemShimmer(),
          );
        },
      ),
    );
  }
}
