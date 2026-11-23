part of 'job_page_imports.dart';

@RoutePage(name: "JobPageRoute")
class JobPage extends StatefulWidget {
  final bool isUserJob;

  const JobPage({super.key, required this.isUserJob});

  @override
  State<JobPage> createState() => _JobPageState();
}

class _JobPageState extends State<JobPage> {
  final JobPageController controller = JobPageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: JobPageAppBarWidget(
        title: Translate.of(context).jobs,
      ),
      body: RequesterConsumer(
        requester: controller.jobsListRequester,
        successBuilder: (context, data, isLoading) {
          return data.isEmpty
              ? const NoJobsFoundWidget()
              : SuccessViewWidget(
                  controller: controller,
                  data: data,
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
                  style: const AppTextStyle.s16_w400(color: Colors.red),
                ),
                const SizedBox(height: 10),
                InkWell(
                  onTap: () => callback.call(),
                  child: Text(
                    Translate.of(context).tryAgain,
                    style: AppTextStyle.s16_w800(color: context.colors.primary),
                  ),
                )
              ],
            )),
          );
        },
        loadingBuilder: (context) => const JobItemShimmer(),
      ),
    );
  }
}
