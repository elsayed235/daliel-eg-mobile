import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/res.dart';

class NoJobsFoundWidget extends StatelessWidget {
  const NoJobsFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 250),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              Res.emptyFolder,
              height: 100,
              width: 100,
              color: context.colors.primary,
            ),
            Text(
              Translate.of(context).no_Jobs,
              style: AppTextStyle.s16_w400(
                color: context.colors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
