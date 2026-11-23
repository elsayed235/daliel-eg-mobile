part of 'review_w_imports.dart';
class BuildCommentText extends StatelessWidget {
  final String? comment ;
  const BuildCommentText({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Text(
        comment??"",
        style: AppTextStyle.s11_w400(
          color: context.colors.black,
        ).copyWith(
          height: 1.2,
          wordSpacing: .5,
        )
      ),
    );
  }
}
