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
        failureBuilder: (BuildContext context, BaseError error, void Function() callback) =>
            EmptyStateView.error(onRetry: callback),
        loadingBuilder: (BuildContext context) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: context.colors.surface,
                borderRadius: BorderRadius.circular(18),
              ),
              child: BaseShimmerWidget(
                child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < 9; i++) ...[
                    // Full-width lines (last one shorter); sized by layout, so
                    // they can never overflow the card.
                    FractionallySizedBox(
                      widthFactor: i == 8 ? 0.55 : 1,
                      child: const SkeletonBox(height: 14, radius: 7),
                    ),
                    const SizedBox(height: 14),
                  ],
                ],
              ),
              ),
            ),
          );
        },
      ),
    );
  }
}
