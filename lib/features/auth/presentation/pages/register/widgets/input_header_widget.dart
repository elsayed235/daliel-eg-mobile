import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class InputHeaderWidget extends StatelessWidget {
  final String title ;
  const InputHeaderWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return  Row(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              title,
              style: AppTextStyle.s12_w500(color: context.colors.black),
            ),
          )
        ]
    );
  }
}
