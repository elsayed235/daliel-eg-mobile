part of "home_w_imports.dart";

class BuildTabIcon extends StatelessWidget {
  final int index;
  final bool active;
  final bool isFist;
  final Map<String, dynamic> data;

  const BuildTabIcon({super.key, required this.index, required this.active, required this.data, required this.isFist});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(
        top: 10,
        start: (index == 2 && isFist) ? 24 : 0,
        end: (index == 1 && isFist) ? 24 : 0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 30,
            child: SvgPicture.asset(
              data["icon"] as String,
              // height: index == 1 ? 15 : (index == 2 ? 24 : 19),
              color: active ? context.colors.primary : context.colors.textColor,
            ),
          ),
          Text(
            (data["title"]) as String,
            style: AppTextStyle.s14_w400(color: active ? context.colors.black : context.colors.textColor),
          )
        ],
      ),
    );
  }
}
