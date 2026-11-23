part of 'job_page_widget_imports.dart';

class SuccessViewWidget extends StatelessWidget {
  final JobPageController controller;
  final List<JobModel> data;

  const SuccessViewWidget({
    super.key,
    required this.controller,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Gaps.vGap10,
        GestureDetector(
          onTap: () => controller.filterBottomSheet(context),
          child: Padding(
            padding:
                const EdgeInsetsDirectional.only(start: 20, top: 5, bottom: 5),
            child: GestureDetector(
              child: Row(
                children: [
                  Text(
                    Translate.of(context).filter,
                    style: AppTextStyle.s15_w400(color: context.colors.primary),
                  ),
                  Gaps.hGap5,
                  Icon(
                    Icons.filter_list_rounded,
                    size: 20,
                    color: context.colors.primary,
                  )
                ],
              ),
            ),
          ),
        ),
        Flexible(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
            itemCount: data.length,
            itemBuilder: (BuildContext context, int index) {
              return JobItemWidget(
                model: data[index],
                onRemoveJob: () => controller.confirmDeleteAccount(
                  data[index],
                  context,
                ),
                editJob: () async {
                  await AutoRouter.of(context).push<bool>(
                    AddAndEditJobPageRoute(
                      model: data[index],
                      toUpDate: true,
                    ),
                  );
                  controller.jobsListRequester.request();
                },
                sesDetails: () =>
                    controller.jobDetailsBottomSheet(data[index], context),
                myJobs: false,
              );
            },
            separatorBuilder: (BuildContext context, int index) => Gaps.vGap10,
          ),
        ),
      ],
    );
  }
}
