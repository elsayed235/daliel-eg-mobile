part of 'reviews_w_imports.dart';

class BuildBusinessHours extends StatelessWidget {
  const BuildBusinessHours({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const BuildBusinessHoursHeader(),
        SizedBox(
          height: 60,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, index) => const BuildDayCard(),
          ),
        )
      ],
    );
  }
}
