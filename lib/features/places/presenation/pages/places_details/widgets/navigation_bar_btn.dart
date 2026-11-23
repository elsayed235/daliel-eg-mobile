part of 'place_details_w_imports.dart';

class NavigationBarBtn extends StatelessWidget {
  const NavigationBarBtn({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
          border: Border.symmetric(horizontal: BorderSide(color: Colors.grey))),
      height: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "AED 550",
                    style: AppTextStyle.s16_w800(color: context.colors.black),
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    "Including VAT",
                    style: AppTextStyle.s10_w400(color: Colors.grey),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 5),
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        color: context.colors.primary, shape: BoxShape.circle),
                    child: Text(
                      "2",
                      style: const AppTextStyle.s16_w800(color: Colors.black),

                    ),
                  ),
                  Text(
                    "View items",
                    style: AppTextStyle.s12_w700(color: context.colors.primary),
                  ),
                ],
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 7),
            width: 140.w,
            height: 36.h,
            decoration: BoxDecoration(
                color: context.colors.primary,
                borderRadius: BorderRadius.circular(5)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "R",
                  style: AppTextStyle.s16_w800(color: context.colors.gold),
                ),
                Text(
                   "eserve",
                  style: AppTextStyle.s16_w800(color: context.colors.white),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
