import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';

class BuildVisitor extends StatelessWidget {
  const BuildVisitor({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        dialogBackgroundColor: Colors.white,
      ),
      child: CupertinoAlertDialog(
        title: Text(Translate.of(context).loginForContinue, style: TextStyle(color: context.colors.black)),
        actions: [
          CupertinoDialogAction(
            child: Text(
              Translate.of(context).back,
              style: TextStyle(
                fontSize: 12,
                color: context.colors.ink,
              ),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            child: Text(
              Translate.of(context).visLogin,
              style: TextStyle(
                fontSize: 12,
                color: context.colors.ink,
              ),
            ),
            onPressed: () => AutoRouter.of(context).replace(ProfileRoute()),
          ),
        ],
      ),
    );
  }
}
