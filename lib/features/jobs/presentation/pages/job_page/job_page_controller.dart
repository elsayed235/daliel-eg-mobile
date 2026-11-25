part of 'job_page_imports.dart';

class JobPageController {

  JobPageController() {
    rangeValuesObs.setValue(values);
    jobsListRequester = JobsListRequester(params: _jobsListParams());
    jobsListRequester.setLoadingState();
    jobsListRequester.request();
    jobsListRequester.request(fromRemote: false,);
  }

  late JobsListRequester jobsListRequester;
  final GlobalKey<FormState> formKey = GlobalKey();
  RangeValues values = const RangeValues(0, 1000000);
  final ObsValue<RangeValues?> rangeValuesObs = ObsValue<RangeValues?>.withInit(null);
  final TextEditingController jobTitleController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final LocationCubit locationCubit = LocationCubit();

  JobsListEntity _jobsListParams() {
    return JobsListEntity(
      title: jobTitleController.text,
      minSalary: rangeValuesObs.getValue()!.start.toInt(),
      maxSalary: rangeValuesObs.getValue()!.end.toInt(),
      lat: locationCubit.state.model!.lat.toString(),
      lng: locationCubit.state.model!.lng.toString(),
    );
  }

  void jobDetailsBottomSheet(JobModel model, BuildContext context) {
    AppBottomSheets.showScrollableBody(
      context: context,
      builder: (ctx) {
        return JobDetailsBottomSheetWidget(model: model,);
      },
    );
  }

  void filterBottomSheet(BuildContext context)async{
    await AppBottomSheets.showScrollableBody(
      context: context,
      builder: (ctx) {
        return FilterBottomSheetWidget(
          jobFiledController: jobTitleController,
          rangeValueObs: rangeValuesObs,
          onApplyFilter: ()=> applyFilter(context),
          onLocationClick: () =>getIt<Utilities>().onLocationClick(context, locationCubit),
          locationFiledController: locationController,
          locationCubit: locationCubit,
          formKey: formKey,);
      },
    );
    jobTitleController.clear();
    locationController.clear();
    rangeValuesObs.setValue(values);
    rangeValuesObs.refresh();
  }

  void confirmDeleteAccount(JobModel model, BuildContext ctx) {
    showCupertinoDialog(
      context: ctx,
      builder: (context) {
        return ConfirmDialog(
          danger: true,
          confirmText: Translate.of(context).areYouSure,
          onPressed: () => removeJob(model, ctx),
        );

      },
    );
  }

  Future<void> removeJob(JobModel model, BuildContext context) async {
    var userId = context.read<UserCubit>().state.model!.id;
    if (model.userId == userId) {
      var result = await getIt<JobsRepositories>().removeJob(model.id);
      result.when(
        isSuccess: (data) {
          jobsListRequester.request();
          AppSnackBar.showSimpleToast(
            msg: Translate.of(context).job_removed,
            type: ToastType.success,
          );
          AutoRouter.of(context).pop();
        },
        isError: (error) {
          AppSnackBar.showSimpleToast(
            msg: Translate.of(context).can_not_remove_job,
            type: ToastType.error,
          );
          AutoRouter.of(context).pop();
        },
      );
    }
  }

  Future<void> applyFilter(BuildContext context) async {
    if(formKey.currentState!.validate()){
      await jobsListRequester.request(params: _jobsListParams());
      getIt<LoadingHelper>().dismissDialog();
      Navigator.pop(context);
    }
  }

}