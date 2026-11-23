part of 'fac_w_imports.dart';

class FAQCard extends StatelessWidget {
  const FAQCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const QuestionTitle(
          isExpanded: true,
        ),
        const QuestionListView(),
        Container(
          height: 6,
          width: MediaQuery.of(context).size.width,
          color: context.colors.primary,
        )
      ],
    );
  }
}
