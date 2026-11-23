part of 'review_w_imports.dart';


class BuildReviewIndicators extends StatelessWidget {
  const BuildReviewIndicators({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        BuildReviewIndicator(number: '5', value: 0.7),
        BuildReviewIndicator(number: '4', value: 0.2),
        BuildReviewIndicator(number: '3', value: 0.5),
        BuildReviewIndicator(number: '2', value: 0.4),
        BuildReviewIndicator(number: '1', value: 0.7),
      ],
    );
  }
}
