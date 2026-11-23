part of 'review_w_imports.dart';

class BuildReviewIndicator extends StatelessWidget {
  final String number;

  final double value;

  const BuildReviewIndicator(
      {Key? key, required this.number, required this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
          '5',
          style: AppTextStyle.s12_w700(color: Colors.grey),
        ),
        Container(
          width: 150,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 5),
          child: LinearProgressIndicator(
            backgroundColor: context.colors.selectedCard,
            color: context.colors.primary,
            value: value,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const Text(
          '100',
          style: AppTextStyle.s12_w700(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
