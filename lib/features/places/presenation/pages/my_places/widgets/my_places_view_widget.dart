part of 'my_places_w_imports.dart';

class MyPlacesViewWidget extends StatefulWidget {
  final List<PlaceModel> data;
  final MyPlacesController controller;

  const MyPlacesViewWidget(
      {super.key, required this.data, required this.controller});

  @override
  State<MyPlacesViewWidget> createState() => _MyPlacesViewWidgetState();
}

class _MyPlacesViewWidgetState extends State<MyPlacesViewWidget> {
  @override
  void initState() {
    widget.controller.myPlacesObs.setValue(widget.data);
    widget.controller.myPlacesObs.refresh();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.data.isNotEmpty,
      replacement: Center(
          child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
            Image.asset(
              Res.noPlaces,
              color: context.colors.primary,
              height: 100,
              width: 100,
            ),
            const SizedBox(height: 10),
            Text(Translate.of(context).noPlaces,
                style: AppTextStyle.s16_w700(
                  color: context.colors.primary,
                ))
          ])),
      child: Column(
        children: [
          GenericTextField(
            controller: widget.controller.filter,
            hint: Translate.of(context).search,
            prefixIcon: Transform.scale(
              scale: 0.5,
              child: SvgPicture.asset(Res.search),
            ),
            fillColor: context.colors.surface,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 9,
              horizontal: 10,
            ).r,
            onChange: (value) {
              if(widget.controller.filter.text.isEmpty){
                widget.controller.myPlacesObs.setValue(widget.data);
                widget.controller.myPlacesObs.refresh();
              }
              if(widget.controller.filter.text.length >=3){
                widget.controller.debouncer.run(() {
                  var value = widget.controller.myPlacesRequester.data;
                  var filteredData = value!.where((element) => element.name.contains(widget.controller.filter.text)).toList();
                  if(filteredData.isNotEmpty){
                    widget.controller.myPlacesObs.setValue(filteredData);
                    widget.controller.myPlacesObs.refresh();
                  }else {
                    return ;
                  }
                });
              }
            },
            margin:
            const EdgeInsets.only(top: 7, left: 10 , right: 10, bottom: 10)
                .r,
            fieldTypes: FieldTypes.normal,
            type: TextInputType.name,
            action: TextInputAction.search,
            validate: (value) => value!.noValidate(),
          ),
          ObsValueConsumer<List<PlaceModel>>(
            observable: widget.controller.myPlacesObs,
            builder: (context, myPlaces) {
              return Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  itemCount: myPlaces.length,
                  itemBuilder: (context, index) => PlaceItemWidget(
                    refresh: () => widget.controller.getMyPlaces(),
                    onRecallData: ()=> widget.controller.getMyPlaces(),
                    model: myPlaces[index],
                    isMyPlace: true,
                    onTap: () => widget.controller.onChangeFav(myPlaces[index].id!, context),
                    deletePlace: () =>
                        widget.controller.confirmDeletePlace(context, myPlaces[index].id!),
                  ),
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 16);
                  },
                ),
              );
            }
          ),
        ],
      ),
    );
  }
}
