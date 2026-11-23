part of 'reviews_w_imports.dart';
class BuildBusinessHoursHeader extends StatelessWidget {
  const BuildBusinessHoursHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        children: [
          const Icon(Icons.access_time, color: Colors.grey),
          const SizedBox(width: 5),
          Text(
            Translate.of(context).businessHours,
            style: AppTextStyle.s14_w800(color: context.colors.black),
          ),
        ],
      ),
    );
  }
}
