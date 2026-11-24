import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

import 'package:pin_code_fields/pin_code_fields.dart';

class PinFieldWidget extends StatelessWidget {
  final Function(String) onComplete;
  final EdgeInsetsGeometry? margin;
  final TextEditingController pinCodeController  ;

  const PinFieldWidget({
    super.key,
    required this.onComplete,
    this.margin,
    required this.pinCodeController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(horizontal: 32),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: PinCodeTextField(
          controller: pinCodeController,
          textStyle: AppTextStyle.s18_w700(color: context.colors.ink),
          length: 4,
          appContext: context,
          onChanged: (String value) {},
          backgroundColor: Colors.transparent,
          animationType: AnimationType.fade,
          pinTheme: PinTheme(
            shape: PinCodeFieldShape.box,
            borderRadius: BorderRadius.circular(10),
            fieldHeight: 52,
            fieldWidth: 52,
            borderWidth: 1.2,
            inactiveColor: context.colors.offWhite,
            activeColor: context.colors.primary,
            selectedColor: context.colors.primary,
            selectedFillColor: context.colors.surface,
            inactiveFillColor: context.colors.offWhite,
            activeFillColor: context.colors.surface,
            disabledColor: context.colors.black,
          ),
          animationDuration: const Duration(milliseconds: 300),
          enableActiveFill: true,
          onCompleted: onComplete,
        ),
      ),
    );
  }
}
