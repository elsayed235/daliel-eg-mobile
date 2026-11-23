import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/errors/base_error.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_state_consumer.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/core/requester/state/requester_state.dart';
import 'package:flutter_tdd/core/theme/motion.dart';

class RequesterConsumer<T> extends StatelessWidget {
  final Requester<T> requester;
  final void Function(BuildContext context, RequesterState<T> state)? listener;
  final Widget Function(BuildContext context, T data, bool isLoading) successBuilder;
  final Widget Function(BuildContext context, BaseError error, VoidCallback callback) failureBuilder;
  final Widget Function(BuildContext context) loadingBuilder;

  /// Cross-fade between loading / success / failure instead of a hard swap,
  /// so skeletons melt into content. Must be false when the builders return
  /// slivers.
  final bool animate;

  const RequesterConsumer({
    super.key,
    required this.requester,
    required this.successBuilder,
    required this.failureBuilder,
    required this.loadingBuilder,
    this.listener,
    this.animate = true,
  });

  @override
  Widget build(BuildContext context) {
    return RequesterStateConsumer(
      requester: requester,
      listener: listener,
      builder: (context, state) {
        // Key by state kind only: data refreshes (success → success) update in
        // place without re-animating.
        final String kind = state.when(
          init: () => 'init',
          loading: () => 'loading',
          success: (_, __) => 'success',
          failure: (_, __) => 'failure',
        );
        final child = state.when(
          init: () => const SizedBox(),
          loading: () => loadingBuilder(context),
          success: (T data, isLoading) => successBuilder(context, data, isLoading ?? false),
          failure: (error, callback) => failureBuilder(context, error, callback),
        );
        if (!animate || AppMotion.reduced(context)) return child;
        return AnimatedSwitcher(
          duration: AppMotion.base,
          switchInCurve: AppMotion.enter,
          switchOutCurve: AppMotion.exit,
          // Top-aligned stack so the outgoing skeleton and incoming content
          // overlap in place (no centre jump while they cross-fade).
          layoutBuilder: (current, previous) => Stack(
            // passthrough: children get exactly the constraints they had
            // before this wrapper existed (no layout changes on any screen).
            fit: StackFit.passthrough,
            alignment: AlignmentDirectional.topStart,
            children: [...previous, if (current != null) current],
          ),
          child: KeyedSubtree(key: ValueKey(kind), child: child),
        );
      },
    );
  }
}
