import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';

/// Empty "my jobs" list: the same animated illustration as the other lists.
class NoJobsFoundWidget extends StatelessWidget {
  const NoJobsFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyStateView(
      icon: AppIcons.briefcase,
      title: Translate.of(context).no_Jobs,
    );
  }
}
