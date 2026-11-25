part of 'user_jobs_imports.dart';

class UserJobsController {
  UserJobsController() {
    rangeValuesObs.setValue(values);
    userJobsRequester = UserJobsRequester(params: _jobsListParams());
    userJobsRequester.setLoadingState();
    userJobsRequester.request();
  }

  late UserJobsRequester userJobsRequester;
  final GlobalKey<FormState> formKey = GlobalKey();
  RangeValues values = const RangeValues(0, 1000000);
  final ObsValue<RangeValues?> rangeValuesObs =
      ObsValue<RangeValues?>.withInit(null);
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
        return JobDetailsBottomSheetWidget(
          model: model,
        );
      },
    );
  }

  void filterBottomSheet(BuildContext context) {
    AppBottomSheets.showScrollableBody(
      context: context,
      builder: (ctx) {
        return FilterBottomSheetWidget(
          jobFiledController: jobTitleController,
          rangeValueObs: rangeValuesObs,
          onApplyFilter: () => applyFilter(context),
          onLocationClick: () => onLocationClick(context),
          locationFiledController: locationController,
          locationCubit: locationCubit,
          formKey: formKey,
        );
      },
    );
  }

  void confirmDeleteJob(BuildContext context, JobModel model) {
    cupertino.showCupertinoDialog(
      context: context,
      builder: (context) {
        return ConfirmDialog(
          danger: true,
          confirmText: Translate.of(context).areYouSure,
          onPressed: () => removeJob(model, context),
        );
      },
    );
  }

  Future<void> removeJob(JobModel model, BuildContext context) async {
    var result = await getIt<JobsRepositories>().removeJob(model.id);
    result.when(
      isSuccess: (data) {
        AutoRouter.of(context).pop();
        userJobsRequester.request();
        AppSnackBar.showSimpleToast(
          msg: Translate.of(context).job_removed,
          type: ToastType.success,
        );
      },
      isError: (error) {
        AutoRouter.of(context).pop();
        return AppSnackBar.showSimpleToast(
          msg: Translate.of(context).can_not_remove_job,
          type: ToastType.error,
        );
      },
    );
  }

  void onLocationClick(BuildContext context) async {
    getIt<LoadingHelper>().showLoadingDialog();
    var loc = await getIt<Utilities>().getCurrentLocation(context);
    locationCubit.onLocationUpdated(
      LocationEntity(
        lat: loc?.latitude ?? 24.774265,
        lng: loc?.longitude ?? 46.738586,
        address: "",
      ),
    );
    getIt<LoadingHelper>().dismissDialog();
    Navigator.of(context).push(
      CupertinoPageRoute(
        builder: (cxt) => BlocProvider.value(
          value: locationCubit,
          child: const LocationAddress(),
        ),
      ),
    );
  }

  Future<void> applyFilter(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      getIt<LoadingHelper>().showLoadingDialog();
      await userJobsRequester.request(params: _jobsListParams());
      getIt<LoadingHelper>().dismissDialog();
      Navigator.pop(context);
    }
  }
}
