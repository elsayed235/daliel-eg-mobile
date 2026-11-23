import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:new_version_plus/new_version_plus.dart';

class UpdateAppDialog extends StatelessWidget {
 final NewVersionPlus newVersion;
 final VersionStatus status;
  const UpdateAppDialog({super.key, required this.newVersion, required this.status});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title:  Text(
        Translate.of(context).updateAvailable,
        style: AppTextStyle.s18_w400(color: context.colors.black)
      ),
      content:  Text(
      Translate.of(context).updateAvailableDesc,
        style:AppTextStyle.s14_w400(color: context.colors.black)
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child:  Text(
            Translate.of(context).cancel,
            style: AppTextStyle.s14_w500(color: context.colors.white),
          ),
        ),
        TextButton(
          onPressed: () {
            newVersion.launchAppStore(status.appStoreLink);
          },
          child:  Text(
            Translate.of(context).updateNow,
            style: AppTextStyle.s14_w500(color: context.colors.white),
          ),
        ),
      ],
    );
  }
}
