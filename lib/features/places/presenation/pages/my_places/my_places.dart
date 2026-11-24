part of 'my_places_imports.dart';

@RoutePage(name: 'MyPlacesRoute')
class MyPlaces extends StatefulWidget {
  const MyPlaces({super.key});

  @override
  State<MyPlaces> createState() => _MyPlacesState();
}

class _MyPlacesState extends State<MyPlaces> {
  late MyPlacesController controller;

  @override
  void initState() {
    controller = MyPlacesController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    return Scaffold(
      floatingActionButton: Container(
        margin: EdgeInsetsDirectional.only(start: 70.w, end: 10.w, bottom: 10.h),
        decoration: BoxDecoration(color: context.colors.primary, shape: BoxShape.circle),
        child: IconButton(
          onPressed: () {
            if (isAuth) {
              AutoRouter.of(context).push(const AddPlace());
            } else {
              Utilities.showAuthDialog(context);
            }
          },
          icon: AppIcon(AppIcons.plus, color: context.colors.white, size: 30),
        ),
      ),
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            AutoRouter.of(context).maybePop();
          },
          child: AppIcon(AppIcons.back, color: context.colors.black),
        ),
        backgroundColor: Colors.transparent,
        title: Text(
          Translate.of(context).myPlaces,
          style: AppTextStyle.s20_w600(
            color: context.colors.black,
          ),
        ),
      ),
      body: RequesterConsumer<List<PlaceModel>>(
        requester: controller.myPlacesRequester,
        loadingBuilder: (context) {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            itemCount: 3,
            itemBuilder: (context, index) => const PlaceItemShimmer(),
          );
        },
        failureBuilder: (context, error, callback) {
          return MyPlacesErrorBuilder(
            error: error.message,
            onPressed: () => controller.getMyPlaces(),
          );
        },
        successBuilder: (context, data, isLoading) {
          return MyPlacesViewWidget(
            data: data, controller: controller,
          );
        },
      ),
    );
  }
}
