part of 'fac_w_imports.dart';
class QuestionTitle extends StatelessWidget {
  final bool isExpanded ;
  const QuestionTitle({super.key, required this.isExpanded});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 18.w),
        height: 48.h,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: isExpanded ? context.colors.primary : context.colors.blueGrey,
        ),
        child:  Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "How do I Reset My Password?",
              style: AppTextStyle.s14_w500(color: isExpanded ? context.colors.white : context.colors.primary),
            ),
            Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isExpanded ? context.colors.white : context.colors.primary,
                ),
                child: AppIcon(
                  isExpanded ? AppIcons.minus : AppIcons.plus,
                  color: isExpanded ? context.colors.primary : context.colors.black,
                  size: 16,
                )
            )
          ],
        )
    );
  }
}
