part of 'fac_imports.dart';

@RoutePage(name: 'FAQRoute')
class FAQ extends StatefulWidget {
  const FAQ({super.key});

  @override
  State<FAQ> createState() => _FAQState();
}

class _FAQState extends State<FAQ> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'Edit My Profile',
          style: AppTextStyle.s14_w600(color: context.colors.black),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BuildAppBarIcon(
          onTab: () {
            AutoRouter.of(context).pop();
          },
          icon: AppIcon(
            AppIcons.back,
            color: context.colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            height: 52.h,
            decoration: BoxDecoration(
              border: Border.all(
                color: context.colors.blueGrey,
              ),
            ),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: List.generate(
                4,
                (index) => const SectionCardWidget(),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              children: const [
                FAQSectionWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
