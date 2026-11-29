part of 'add_and_edit_job_imports.dart';

class AddJobController {
  final TextEditingController jobFiledController = TextEditingController();
  final TextEditingController descFiledController = TextEditingController();
  final TextEditingController salaryFiledController = TextEditingController();
  final TextEditingController locationFiledController = TextEditingController();
  final TextEditingController dateFiledController = TextEditingController();

  // How an applicant reaches the employer. Optional, but an ad with none
  // can only be read, never acted on.
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController whatsappController = TextEditingController();
  final TextEditingController companyController = TextEditingController();
  final ObsValue<DateTime?> expireDateObs = ObsValue<DateTime?>.withInit(null);
  final ObsValue<String> locationObs = ObsValue<String>.withInit("");
  final LocationCubit locationCubit = LocationCubit();
  final GlobalKey<FormState> formKey = GlobalKey();
  String dateWithFormat = "";

  String getLocation(String address) {
    List<String> location = address.split(', ');
    String result = location.sublist(1, 3).join(',').trim();
    return result;
  }

  void datePicker(
    BuildContext context,
  ) async {
    String lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    FocusScope.of(context).unfocus();
    Future.delayed(const Duration(microseconds: 10));
    final initialDate = DateTime(
      DateTime.now().day + 1,
      DateTime.now().month,
      DateTime.now().year,
    );
    final lastDate = DateTime.now().add(const Duration(days: 365));
    final value = expireDateObs.getValue();

    DateTime? selectedDate = await showDatePicker(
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
      context: context,
      lastDate: lastDate,
      firstDate: DateTime.now().add(const Duration(days: 1)),
      initialDate: DateTime.now().add(const Duration(days: 1)),
    );
    expireDateObs.setValue(selectedDate ?? value);
    expireDateObs.refresh();
    dateFiledController.text = getIt<Utilities>().formatDate(expireDateObs.getValue()!);
    if (selectedDate != null) {
      String formattedDate = DateFormat('MM-dd-yyyy', "en").format(selectedDate);
      dateWithFormat = formattedDate;
      formattedDate = DateFormat('dd-MM-yyyy', lang).format(selectedDate);
    }
  }

  Future<void> addJob(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      var result = await getIt<JobsRepositories>().addJob(_addJobParams());
      result.when(
        isSuccess: (data) {
          AutoRouter.of(context).pop(true);
          AppSnackBar.showSimpleToast(
            msg: Translate.of(context).added_successfully,
            type: ToastType.success,
          );
        },
        isError: (error) {
          AutoRouter.of(context).pop();
          return AppSnackBar.showWarningSnackBar(
            message: Translate.of(context).added_failed,
          );
        },
      );
    }
  }

  AddJobsEntity _addJobParams() {
    return AddJobsEntity(
        lat: locationCubit.state.model!.lat.toString(),
        lng: locationCubit.state.model!.lng.toString(),
        title: jobFiledController.text,
        description: descFiledController.text,
        location: locationFiledController.text,
        expireDate: dateWithFormat,
        salary: salaryFiledController.text == "" ? 0 : int.parse(salaryFiledController.text),
        phone: phoneController.text.trim(),
        whatsapp: whatsappController.text.trim(),
        companyName: companyController.text.trim());
  }

  String formatDate(
    DateTime selectedDate,
  ) {
    String lang =
        getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;
    return DateFormat('dd-MM-yyyy', lang).format(selectedDate);
  }

  Future<void> updateJob(BuildContext context, String id) async {
    if (formKey.currentState!.validate()) {
      var result = await getIt<JobsRepositories>().updateJob(_updateJobParams(id));
      result.when(
        isSuccess: (data) {
          AutoRouter.of(context).pop(true);
          print("data: $data");
          AppSnackBar.showSuccessSnackBar(Translate.of(context).Job_updated_successfully);
        },
        isError: (error) {
          return AppSnackBar.showWarningSnackBar(
            message: Translate.of(context).update_failed,
          );
        },
      );
    }
  }

  UpdateJobEntity _updateJobParams(String id) {
    var entity = UpdateJobEntity(
        lat: locationCubit.state.model!.lat.toString(),
        lng: locationCubit.state.model!.lng.toString(),
        title: jobFiledController.text,
        description: descFiledController.text,
        location: locationFiledController.text,
        expireDate: dateWithFormat,
        salary: int.parse(salaryFiledController.text),
        phone: phoneController.text.trim(),
        whatsapp: whatsappController.text.trim(),
        companyName: companyController.text.trim(),
        id: id);
    return entity;
  }
}
