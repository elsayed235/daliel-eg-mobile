import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';

/// Lets the owner of a place answer a review on it.
///
/// The server checks the ownership itself, so this never has to be trusted
/// from the client; the sheet just collects the text.
///
/// Returns true when a reply was saved, so the caller can refresh.
Future<bool?> showReplyToReviewSheet(
  BuildContext context, {
  required int commentId,
  String? existingReply,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: context.colors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
    builder: (_) => _ReplySheet(commentId: commentId, existingReply: existingReply),
  );
}

class _ReplySheet extends StatefulWidget {
  final int commentId;
  final String? existingReply;

  const _ReplySheet({required this.commentId, this.existingReply});

  @override
  State<_ReplySheet> createState() => _ReplySheetState();
}

class _ReplySheetState extends State<_ReplySheet> {
  late final TextEditingController _reply =
      TextEditingController(text: widget.existingReply ?? '');

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final model = HttpRequestModel(
      url: ApiNames.replyToComment,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      isFormData: true,
      showLoader: true,
      // An empty reply clears a previous one, which is the only way to take
      // back something you wish you had not written.
      requestBody: {"commentId": widget.commentId, "reply": _reply.text.trim()},
    );
    final result = await GenericHttpImpl<bool>().call(model);
    if (!mounted) return;
    result.when(
      isSuccess: (_) {
        Navigator.of(context).pop(true);
        AppSnackBar.showSimpleToast(
          msg: Translate.of(context).reply_sent,
          type: ToastType.success,
        );
      },
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.reply_to_review, style: AppTextStyle.s18_w700(color: colors.ink)),
            const SizedBox(height: 14),
            GenericTextField(
              fieldTypes: FieldTypes.rich,
              type: TextInputType.multiline,
              action: TextInputAction.newline,
              max: 5,
              autoFocus: true,
              controller: _reply,
              hint: t.reply_hint,
              fillColor: colors.surface,
              validate: (value) => null,
            ),
            const SizedBox(height: 18),
            AppTextButton.minCustom(
              onPressed: _send,
              text: t.save,
              bgColor: colors.primary,
              txtColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
