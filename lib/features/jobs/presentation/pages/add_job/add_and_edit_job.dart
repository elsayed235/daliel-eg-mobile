part of 'add_and_edit_job_imports.dart';

@RoutePage<bool>(name: "AddAndEditJobPageRoute")
class AddAndEditJob extends StatefulWidget {
  final JobModel? model;
  final bool toUpDate;

  const AddAndEditJob({super.key, this.model, required this.toUpDate});

  @override
  State<AddAndEditJob> createState() => _AddAndEditJobState();
}

class _AddAndEditJobState extends State<AddAndEditJob> {
  final AddJobController controller = AddJobController();

  @override
  void initState() {
    super.initState();
    if (widget.toUpDate) {
      controller.jobFiledController.text = widget.model!.title;
      controller.descFiledController.text = widget.model!.description;
      controller.salaryFiledController.text = widget.model!.salary.toString();
      controller.dateFiledController.text = controller.formatDate(
        DateTime.parse(
          widget.model!.expireDate,
        ),
      );
      controller.locationFiledController.text = widget.model!.location ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    var locationCubit = controller.locationCubit;
    var toUpdate = widget.toUpDate;
    return Scaffold(
      appBar: JobPageAppBarWidget(
        title: toUpdate
            ? Translate.of(context).update_job
            : Translate.of(context).add_job,
      ),
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            GenericTextField(
              fieldTypes: FieldTypes.normal,
              controller: controller.jobFiledController,
              type: TextInputType.text,
              label: toUpdate
                  ? Translate.of(context).new_job
                  : Translate.of(context).job,
              action: TextInputAction.next,
              margin: const EdgeInsets.only(bottom: 20),
              validate: (value) => value?.validateEmpty(),
            ),
            GenericTextField(
              fieldTypes: FieldTypes.normal,
              controller: controller.descFiledController,
              type: TextInputType.text,
              label: Translate.of(context).description,
              action: TextInputAction.next,
              margin: const EdgeInsets.only(bottom: 20),
              validate: (value) => value?.validateEmpty(),
            ),
            GenericTextField(
              fieldTypes: FieldTypes.normal,
              controller: controller.salaryFiledController,
              type: TextInputType.number,
              label: Translate.of(context).salary,
              action: TextInputAction.done,
              margin: const EdgeInsets.only(bottom: 20),
              validate: (value) => value?.validateSalary(),
            ),
            ObsValueConsumer(
                observable: controller.expireDateObs,
                builder: (context, value) {
                  return GenericTextField(
                    fieldTypes: FieldTypes.clickable,
                    controller: controller.dateFiledController,
                    type: TextInputType.number,
                    label: Translate.of(context).job_expire_date,
                    action: TextInputAction.done,
                    margin: const EdgeInsets.only(bottom: 20),
                    validate: (value) => value?.validateEmpty(),
                    suffixIcon: Icon(
                      Icons.calendar_month_outlined,
                      size: 20,
                      color: context.colors.primary,
                    ),
                    onTab: () => controller.datePicker(context),
                  );
                }),
            LocationFiledWidget(
              locationCubit: locationCubit,
              formatAddress: true,
              locationFiledController: controller.locationFiledController,
            ),
            Gaps.vGap64,
            AppTextButton.maxCustom(
              text: toUpdate
                  ? Translate.of(context).update
                  : Translate.of(context).add,
              onPressed: toUpdate
                  ? () => controller.updateJob(context, widget.model!.id)
                  : () => controller.addJob(context),
            )
          ],
        ),
      ),
    );
  }
}
