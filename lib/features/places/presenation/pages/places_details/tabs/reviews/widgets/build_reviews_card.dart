part of 'review_w_imports.dart';

class BuildReviewsCard extends StatelessWidget {
  const BuildReviewsCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          BuildReviewDetails(),
          BuildReviewIndicators(),
        ],
      ),
    );
  }
}
