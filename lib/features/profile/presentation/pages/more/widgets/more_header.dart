part of './more_w_imports.dart';

/// Profile card: avatar, name, contact line and edit action.
class MoreHeader extends StatelessWidget {
  final MoreController controller;

  const MoreHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final user = context.watch<UserCubit>().state.model;
    final name = (user?.userName ?? '').trim();
    final contact = [(user?.phone ?? '').trim(), (user?.email ?? '').trim()].firstWhere(
      (e) => e.isNotEmpty,
      orElse: () => '',
    );

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [colors.primarySoft, colors.surface],
        ),
        border: Border.all(color: colors.primaryLight),
      ),
      child: Row(
        children: [
          const MoreAvatar(),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.isEmpty ? Translate.of(context).guest : name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.s18_w700(color: colors.ink).copyWith(height: 1.3),
                ),
                if (contact.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    contact,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textDirection: TextDirection.ltr,
                    style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400),
                  ),
                ],
                const SizedBox(height: 10),
                EditProfileButton(controller: controller),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
