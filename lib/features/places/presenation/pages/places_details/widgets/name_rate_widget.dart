part of 'place_details_w_imports.dart';

class NameRateWidget extends StatelessWidget {
  final String name;

  const NameRateWidget({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            name,
            style: AppTextStyle.s18_w500(color: context.colors.ink).copyWith(
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
