part of 'fac_w_imports.dart';
class FAQSectionWidget extends StatelessWidget {
  const FAQSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SectionTitle(),
        FAQCard(),
      ],
    );
  }
}
