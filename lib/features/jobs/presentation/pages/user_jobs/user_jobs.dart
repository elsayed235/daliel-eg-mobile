part of 'user_jobs_imports.dart';

@RoutePage(name: "UserJobsPageRoute")
class UserJobs extends StatefulWidget {
  const UserJobs({super.key});

  @override
  State<UserJobs> createState() => _UserJobsState();
}

class _UserJobsState extends State<UserJobs> {
  final UserJobsController controller = UserJobsController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: JobPageAppBarWidget(
        title: Translate.of(context).my_jobs,
      ),
      body: RequesterConsumer(
        requester: controller.userJobsRequester,
        successBuilder: (context, data, isLoading) {
          return data.isEmpty
              ? const NoJobsFoundWidget()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Gaps.vGap5,
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 20),
                      child: GestureDetector(
                        onTap: () => controller.filterBottomSheet(context),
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
                    Gaps.vGap5,
                    Flexible(
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 25,
                        ),
                        itemCount: data.length,
                        itemBuilder: (BuildContext context, int index) {
                          return JobItemWidget(
                            onRemoveJob: () => controller.confirmDeleteJob(
                              context,
                              data[index],
                            ),
                            editJob: () async {
                              var result = await AutoRouter.of(context).push<bool>(
                                AddAndEditJobPageRoute(model: data[index], toUpDate: true),
                              );
                              if(result == true) {
                                controller.userJobsRequester.request();
                              }
                              // controller.userJobsRequester.request();
                            },
                            model: data[index],
                            sesDetails: () => controller.jobDetailsBottomSheet(
                              data[index],
                              context,
                            ),
                            myJobs: true,
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) => Gaps.vGap10,
                      ),
                    ),
                  ],
                );
        },
        failureBuilder: (context, error, callback) {
          return SizedBox(
            height: 200,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    Translate.of(context).error_general,
                    style: const AppTextStyle.s16_w400(
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 10),
                  InkWell(
                    onTap: () => callback.call(),
                    child: Text(
                      Translate.of(context).tryAgain,
                      style: AppTextStyle.s16_w800(
                        color: context.colors.primary,
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
        loadingBuilder: (context) {
          return const JobItemShimmer();
        },
      ),
      floatingActionButton: InkWell(
        onTap: () async {
          await AutoRouter.of(context).push<bool>(
            AddAndEditJobPageRoute(
              model: null,
              toUpDate: false,
            ),
          );
          controller.userJobsRequester.request();
        },
        child: Container(
          padding: const EdgeInsets.all(10),
          margin: EdgeInsetsDirectional.only(
            start: 70.w,
            end: 10.w,
            bottom: 10.h,
          ),
          decoration: BoxDecoration(
            color: context.colors.primary,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.add,
            color: context.colors.white,
            size: 25,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
