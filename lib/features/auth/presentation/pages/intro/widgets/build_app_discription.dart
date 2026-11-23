part of 'intro_w_imports.dart';

class BuildAppDiscription extends StatelessWidget {
  const BuildAppDiscription({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: Column(
        children: [
          Text(
            textAlign: TextAlign.center,
            Translate.of(context).welcome,
            style: AppTextStyle.s29_w700(
              color: context.colors.primary,
            ).copyWith(
              height: 1.3
            ),
          ),
        ],
      ),
    );
  }
}
