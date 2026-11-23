part of 'add_offer_imports.dart';

class AddOfferController {
  final GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController name = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final ObsValue<File?> imageObs = ObsValue.withInit(null);
  final ObsValue<String> dateObs = ObsValue.withInit('');
  String dateWithFormat = "";

  Future<void> pickImage(BuildContext context) async {
    await getIt<Utilities>().getImageFile(context).then(
          (data) => imageObs.setValue(data),
        );
  }

  Future<void> selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
      firstDate: DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
      lastDate: DateTime(DateTime.now().year + 1, DateTime.now().month + 1, DateTime.now().day + 1),
      builder: (context, child) {
        return Theme(
          data: ThemeData(
            colorScheme: ColorScheme.light(
              primary: context.colors.primary,
              onPrimary: const Color(0XFFF4CB4B),
            ),
          ),
          child: child!,
        );
      },
    );
    if (pickedDate != null) {
      String formattedDate = DateFormat('MM-dd-yyyy', "en").format(pickedDate);
      dateWithFormat = formattedDate;
      formattedDate = DateFormat('dd-MM-yyyy', "en").format(pickedDate);
      dateController.text = formattedDate;
    }
  }

  Future<void> addOffer(int id, BuildContext context) async {
    if (imageObs.getValue() == null) {
      AppSnackBar.showSimpleToast(msg: Translate.of(context).imageRequired);
      return;
    }
    if (formKey.currentState!.validate()) {
      var params = _offerParams(id);
      var result = await getIt<PlacesRepository>().addOffer(params);
      result.when(
        isSuccess: (data) async {
          await AutoRouter.of(context).maybePop(data);
          AppSnackBar.showSimpleToast(msg: Translate.of(context).itemAdded, type: ToastType.success);
        },
        isError: (error) {
          Future.delayed(
            const Duration(seconds: 1),
            () => AutoRouter.of(context).push(
              const ContactUsRoute(),
            ),
          );
        },
      );
    }
  }

  AddPlaceOfferParams _offerParams(int id) {
    return AddPlaceOfferParams(
      img: imageObs.getValue()!,
      placeId: id,
      title: name.text,
      period: dateWithFormat,
    );
  }
}
