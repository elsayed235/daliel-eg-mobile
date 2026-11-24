part of 'terms_imports.dart';

@RoutePage()
class Terms extends StatefulWidget {
  const Terms({Key? key}) : super(key: key);

  @override
  _TermsState createState() => _TermsState();
}

class _TermsState extends State<Terms> {
  final TermsController controller = TermsController();

  @override
  void initState() {
    controller.getAboutUs();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(centerTitle: false, title: Text(Translate.of(context).whoAreWe)),
      body: RequesterConsumer(
        requester: controller.requester,
        successBuilder: (context, data, isLoading) => Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: context.colors.surface,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                data.aboutUs,
                style: AppTextStyle.s14_w400(color: context.colors.ink).copyWith(height: 1.8),
              ),
            ),
          ),
        ),
        failureBuilder:
            (BuildContext context, BaseError error, void Function() callback) {
          return Center(
            child: Column(
              children: [
                Text(
                  Translate.of(context).error_BadRequest_Error,
                  style: AppTextStyle.s14_w400(color: context.colors.black),
                ),
                Gaps.vGap12,
                TextButton(
                  onPressed: callback,
                  child: Text(
                    Translate.of(context).retry,
                    style: AppTextStyle.s14_w400(color: context.colors.primary),
                  ),
                ),
              ],
            ),
          );
        },
        loadingBuilder: (BuildContext context) {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              itemCount: 30,
              itemBuilder: (context, index) => const TextShimmer(
              lineWidthPercent:1.9,
            ),
          );
        },
      ),
    );
  }
}
