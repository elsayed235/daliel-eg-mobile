part of 'register_widgets_imports.dart';

class BuildRegisterBtn extends StatelessWidget {
  final RegisterController controller ;
  const BuildRegisterBtn({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => controller.register(context),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: context.colors.primary,
        ),
        child: Text(
          textAlign: TextAlign.center,
           Translate.of(context).createAccount,
          style: AppTextStyle.s16_w700(color:context.colors.white)

        ),
      ),
    );
  }
}
