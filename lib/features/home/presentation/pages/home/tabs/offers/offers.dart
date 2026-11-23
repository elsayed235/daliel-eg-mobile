part of 'offers_imports.dart';

class Offers extends StatefulWidget {
  const Offers({super.key});

  @override
  State<Offers> createState() => _OffersState();
}

class _OffersState extends State<Offers> {
  late OffersController controller;

  @override
  void initState() {
    controller = OffersController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    return Scaffold(
      // floatingActionButton: Container(
      //   margin: const EdgeInsets.all(10),
      //   decoration: BoxDecoration(
      //     color: context.colors.primary,
      //     shape: BoxShape.circle,
      //   ),
      //   child: IconButton(
      //     onPressed: () {
      //       if (isAuth) {
      //         AutoRouter.of(context).push(
      //           const AddRealStateRoute(),
      //         );
      //       } else {
      //         Utilities.showAuthDialog(context);
      //       }
      //     },
      //     icon: Icon(
      //       Icons.add,
      //       color: context.colors.white,
      //       size: 30,
      //     ),
      //   ),
      // ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          Translate.of(context).offers,
          style: AppTextStyle.s20_w600(
            color: context.colors.black,
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => controller.getOffers(),
        child: RequesterConsumer<List<OfferModel>>(
          requester: controller._offersRequester,
          loadingBuilder: (context) => ListView.separated(
            padding: const EdgeInsets.only(right: 15, left: 15, bottom: 30),
            separatorBuilder: (context, index) {
              return const SizedBox(height: 10);
            },
            physics: const BouncingScrollPhysics(),
            itemCount: 5,
            itemBuilder: (context, index) => const OfferShimmer(),
          ),
          successBuilder: (context, data, isLoading) => ListView.separated(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(right: 15, left: 15, bottom: 30),
            itemBuilder: (context, index) {
              return OfferWidget(model: data[index]);
            },
            itemCount: data.length,
            separatorBuilder: (context, index) {
              return const SizedBox(height: 10);
            },
          ),
          failureBuilder: (BuildContext context, BaseError error,
              void Function() callback) {
            return Center(
                child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  Translate.of(context).error_general,
                  style: const AppTextStyle.s16_w400(color: Colors.red),
                ),
                const SizedBox(height: 10),
                InkWell(
                  onTap: () => callback.call(),
                  child: Text(
                    Translate.of(context).tryAgain,
                    style: AppTextStyle.s16_w800(color: context.colors.primary),
                  ),
                )
              ],
            ));
          },
        ),
      ),
    );
  }
}
