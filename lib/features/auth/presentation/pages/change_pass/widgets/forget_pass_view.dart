part of 'change_pass_w_imports.dart';

class ForgetPassView extends StatelessWidget {
  const ForgetPassView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        Text(
          Translate.of(context).didUForgetPass,
          style: const AppTextStyle.s14_w400(
            color: Colors.grey,
          ),
        ),
         Text(
          Translate.of(context).reset_pass,
          style: const AppTextStyle.s14_w400(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
