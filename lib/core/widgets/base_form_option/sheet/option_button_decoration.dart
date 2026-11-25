import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';

/// The closed state of a dropdown field. Matches the text inputs: same
/// white fill, radius, hairline border and height.
class OptionButtonDecoration extends StatelessWidget {
  final Widget child;
  final BoxConstraints? constraints;
  final EdgeInsetsGeometry? padding;
  final Border? border;

  const OptionButtonDecoration(
      {super.key, required this.child, this.constraints, this.border, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: constraints ?? const BoxConstraints(minHeight: AppRadius.inputHeight, maxHeight: AppRadius.inputHeight),
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: border ?? Border.all(color: context.colors.borderColor, width: 1),
      ),
      child: child,
    );
  }
}
