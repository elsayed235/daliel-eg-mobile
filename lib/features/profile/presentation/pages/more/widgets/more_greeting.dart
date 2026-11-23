part of './more_w_imports.dart';
class MoreGreeting extends StatelessWidget {
  const MoreGreeting({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.start,
      text: TextSpan(
        text: '${Translate.of(context).hi} \n',
        style: AppTextStyle.s16_w400(color: context.colors.black),
        children: <TextSpan>[
          TextSpan(
            text: context.watch<UserCubit>().state.model?.userName??"",
            style: AppTextStyle.s16_w800(
              color: context.colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
