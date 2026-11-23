part of 'reviews_w_imports.dart';

class BuildDayCard extends StatelessWidget {
  const BuildDayCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      width: 104,
      height: 36,
      decoration: BoxDecoration(
        color: context.colors.lightGreen,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            "Saturday",
            style: AppTextStyle.s12_w700(color:context.colors.black),
          ),
          Text(
            "8:00 - 18:00",
            style: AppTextStyle.s12_w700(color:context.colors.primary),
          ),
        ],
      ),
    );
  }
}
