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
        centerTitle: false,
        title: Text(
          Translate.of(context).offers,
          style: AppTextStyle.s24_w700(color: context.colors.ink),
        ),
      ),
      body: RefreshIndicator(
        color: context.colors.primary,
        onRefresh: () => controller.getOffers(),
        child: RequesterConsumer<List<OfferModel>>(
          requester: controller._offersRequester,
          loadingBuilder: (context) => ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 120),
            separatorBuilder: (context, index) => const SizedBox(height: 14),
            physics: const BouncingScrollPhysics(),
            itemCount: 5,
            itemBuilder: (context, index) => const OfferShimmer(),
          ),
          successBuilder: (context, data, isLoading) => data.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(height: MediaQuery.sizeOf(context).height * 0.18),
                    EmptyStateView(
                      icon: Icons.local_offer_outlined,
                      title: Translate.of(context).offers,
                      message: Translate.of(context).no_offers_now,
                    ),
                  ],
                )
              : ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 120),
            itemBuilder: (context, index) {
              return OfferWidget(model: data[index]);
            },
            itemCount: data.length,
            separatorBuilder: (context, index) => const SizedBox(height: 14),
          ),
          failureBuilder: (BuildContext context, BaseError error, void Function() callback) {
            return Center(child: SectionErrorView(onRetry: callback));
          },
        ),
      ),
    );
  }
}
