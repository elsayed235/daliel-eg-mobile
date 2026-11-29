import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/user_cubit/user_cubit.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_comment_model/product_comment_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/requesters/get_product_comments_requester.dart';

/// Questions and answers under a listing.
///
/// Buyers ask about condition, delivery and price here instead of only being
/// able to phone. The seller can switch comments off per listing
/// (`HasComments`), and when they do the section says so rather than
/// disappearing — otherwise it just looks broken.
class ProductComments extends StatefulWidget {
  final String productId;
  final bool enabled;

  const ProductComments({super.key, required this.productId, required this.enabled});

  @override
  State<ProductComments> createState() => _ProductCommentsState();
}

class _ProductCommentsState extends State<ProductComments> {
  late final GetProductCommentsRequester requester =
      GetProductCommentsRequester(widget.productId);
  final TextEditingController _input = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.enabled) {
      requester.setLoadingState();
      requester.request();
    }
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    if (context.read<DeviceCubit>().state.model.auth != true) {
      Utilities.showAuthDialog(context);
      return;
    }

    final result = await ProductCommentActions.add(
      productId: widget.productId,
      comment: text,
    );
    if (!mounted) return;
    result.when(
      isSuccess: (_) {
        _input.clear();
        FocusScope.of(context).unfocus();
        requester.request();
      },
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }

  Future<void> _remove(ProductCommentModel comment) async {
    final result = await ProductCommentActions.remove(comment.id);
    if (!mounted) return;
    result.when(
      isSuccess: (_) => requester.request(),
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);

    if (!widget.enabled) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
        child: Text(
          t.product_comments_closed,
          style: AppTextStyle.s13_w500(color: colors.textColor),
        ),
      );
    }

    final myId = context.watch<UserCubit>().state.model?.id ?? '';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.product_comments, style: AppTextStyle.s16_w700(color: colors.ink)),
          const SizedBox(height: 10),
          RequesterConsumer<List<ProductCommentModel>>(
            requester: requester,
            successBuilder: (context, data, isLoading) {
              if (data.isEmpty) {
                return Text(
                  t.product_no_comments,
                  style: AppTextStyle.s13_w500(color: colors.textColor)
                      .copyWith(fontWeight: FontWeight.w400),
                );
              }
              return Column(
                children: [
                  for (final comment in data)
                    _CommentRow(
                      comment: comment,
                      // Only your own comment gets a delete.
                      onRemove: comment.userId == myId && myId.isNotEmpty
                          ? () => _remove(comment)
                          : null,
                    ),
                ],
              );
            },
            failureBuilder: (context, error, callback) => TextButton(
              onPressed: callback,
              child: Text(t.tryAgain, style: AppTextStyle.s13_w500(color: colors.primaryDeep)),
            ),
            loadingBuilder: (context) => const BaseShimmerWidget(
              child: Column(
                children: [
                  SkeletonBox(height: 56, radius: AppRadius.md),
                  SizedBox(height: 8),
                  SkeletonBox(height: 56, radius: AppRadius.md),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: GenericTextField(
                  fieldTypes: FieldTypes.normal,
                  type: TextInputType.text,
                  action: TextInputAction.send,
                  controller: _input,
                  hint: t.product_comment_hint,
                  fillColor: colors.surface,
                  margin: EdgeInsets.zero,
                  onSubmit: _send,
                  validate: (value) => null,
                ),
              ),
              const SizedBox(width: 8),
              Material(
                color: colors.primary,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: _send,
                  child: const SizedBox(
                    width: 46,
                    height: 46,
                    child: Center(
                      child: AppIcon(AppIcons.arrowForward, size: 18, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CommentRow extends StatelessWidget {
  final ProductCommentModel comment;
  final VoidCallback? onRemove;

  const _CommentRow({required this.comment, this.onRemove});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: colors.borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  (comment.userFullName ?? '').trim(),
                  style: AppTextStyle.s13_w500(color: colors.ink)
                      .copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  comment.comment ?? '',
                  style: AppTextStyle.s13_w500(color: colors.textColor)
                      .copyWith(fontWeight: FontWeight.w400, height: 1.4),
                ),
              ],
            ),
          ),
          if (onRemove != null)
            IconButton(
              onPressed: onRemove,
              visualDensity: VisualDensity.compact,
              icon: AppIcon(AppIcons.trash, size: 16, color: colors.error),
            ),
        ],
      ),
    );
  }
}
