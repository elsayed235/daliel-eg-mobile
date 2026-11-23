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
            style: const AppTextStyle.s18_w500(color: Colors.black).copyWith(
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
