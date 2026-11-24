part of 'fac_w_imports.dart';

class QuestionListView extends StatelessWidget {
  const QuestionListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33.0, vertical: 10),
      child: Column(
        children: List.generate(
          5,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.colors.blueGrey,
                  ),
                  child: Text(
                    "3",
                    style: AppTextStyle.s12_w400(color: context.colors.ink),
                  ),
                ),
                Gaps.hGap8,
                SizedBox(
                  width: 270.w,
                  child: Text(
                    textAlign: TextAlign.start,
                    "Head to Reserva or download the Fresha App and select Sign up.",
                    style: AppTextStyle.s14_w400(color: context.colors.ink),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
