part of 'filter_imports.dart';

@RoutePage(name: 'FilterRoute')
class Filter extends StatefulWidget {
  const Filter({super.key});

  @override
  State<Filter> createState() => _FilterState();
}

class _FilterState extends State<Filter> {
  late FilterController controller;

  @override
  void initState() {
    controller = FilterController();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: Translate.of(context).filter,
      ),
      body: Column(
        children: [
          GenericTextField(
            controller: controller.filter,
            hint: Translate.of(context).search,
            prefixIcon: Transform.scale(
              scale: 0.5,
              child: SvgPicture.asset(Res.search),
            ),
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 9,
              horizontal: 10,
            ).r,
            onSubmit: () => controller.searchRequest(context),
            onChange: (value) {
              if(controller.filter.text.length >=3){
                controller.debouncer.run(() {
                  controller.searchRequest(context);
                });
              }
            },
            margin:
                const EdgeInsets.only(top: 7, left: 10, right: 10, bottom: 10)
                    .r,
            fieldTypes: FieldTypes.normal,
            type: TextInputType.name,
            action: TextInputAction.search,
            validate: (value) => value!.noValidate(),
          ),
          Expanded(
            child: RequesterConsumer<List<PlaceModel>>(
                loadingBuilder: (context) => ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: 8,
                      itemBuilder: (BuildContext context, int index) =>
                          const PlaceItemShimmer(),
                      separatorBuilder: (BuildContext context, int index) =>
                          const SizedBox(height: 10),
                    ),
                requester: controller.filterRequester,
                failureBuilder: (context, error, callback) => SizedBox(
                      height: 200,
                      child: Center(
                          child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            Translate.of(context).error_general,
                            style:
                                const AppTextStyle.s16_w400(color: Colors.red),
                          ),
                          const SizedBox(height: 10),
                          InkWell(
                            onTap: () => callback.call(),
                            child: Text(
                              Translate.of(context).tryAgain,
                              style: AppTextStyle.s16_w800(
                                  color: context.colors.primary),
                            ),
                          )
                        ],
                      )),
                    ),
                successBuilder: (context, data, isLoading) {
                  return Visibility(
                    visible: data.isNotEmpty,
                    replacement: Padding(
                      padding: const EdgeInsets.only(top: 200).r,
                      child: Center(
                        child: Column(
                          children: [
                            Image.asset(
                              Res.pageNotFound,
                              width: 50.w,
                              height: 50.h,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Text(
                              Translate.of(context).noResults,
                              style: AppTextStyle.s12_w600(
                                color: context.colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    child: Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10)
                            .r,
                        itemBuilder: (context, index) => PlaceItemWidget(
                          isMyPlace: false,
                          onRecallData: () => controller.searchRequest(context),
                          onTap: () => controller.onFavourite(context, index),
                          model: data[index],
                        ),
                        itemCount: data.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 10),
                      ),
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}
