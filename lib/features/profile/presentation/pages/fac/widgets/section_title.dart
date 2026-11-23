// ignore_for_file: deprecated_member_use

part of 'fac_w_imports.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 18.w,
        vertical: 18.h
      ),
      child: Row(
          children: [
            SvgPicture.asset(Res.userIcon, color: context.colors.primary,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Text("Account", style: AppTextStyle.s16_w700(color: context.colors.primary),),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.colors.primary,
              ),
              child: const Text(
                "3",
                style: AppTextStyle.s12_w400(color: Colors.white),
              ),
            )
          ]
      ),
    );
  }
}
