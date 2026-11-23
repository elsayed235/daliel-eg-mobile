part of 'main_screen_w_imports.dart';

class BuyAndSellHomeButton extends StatelessWidget {
  const BuyAndSellHomeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => AppSnackBar.showSimpleToast(msg: "قريباً", color: context.colors.primary),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xffE8F5FE),
        ),
        child: Row(
          children: [
            SvgPicture.asset(Res.buy),
            Gaps.hGap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${Translate.s.easy_buy_sell} 🏷️",
                    style: AppTextStyle.s14_w700(color: context.colors.black),
                  ),
                  Gaps.vGap4,
                  Text(
                    Translate.s.easy_buy_sell_desc,
                    style: AppTextStyle.s12_w400(color: context.colors.grey600),
                  ),
                ],
              ),
            ),
            Gaps.hGap15,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: context.colors.white,
                border: Border.all(color: context.colors.greyWhite),
              ),
              child: Text(
                Translate.s.start_now,
                style: AppTextStyle.s12_w400(color: context.colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
