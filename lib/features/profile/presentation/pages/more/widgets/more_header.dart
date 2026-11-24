part of './more_w_imports.dart';

/// Profile card: photo, name, phone and an edit pencil at the end.
class MoreHeader extends StatelessWidget {
  final MoreController controller;

  const MoreHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final user = context.watch<UserCubit>().state.model;
    final name = (user?.userName ?? '').trim();
    final contact = [(user?.phone ?? '').trim(), (user?.email ?? '').trim()].firstWhere(
      (e) => e.isNotEmpty,
      orElse: () => '',
    );
    void edit() => controller.getMoreItemRoot(context, MoreTabs.editProfile);
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: edit,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              MoreAvatar(name: name),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name.isEmpty ? t.guest : name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s16_w700(color: colors.ink).copyWith(fontSize: 17, height: 1.3),
                    ),
                    if (contact.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        contact,
                        textDirection: TextDirection.ltr,
                        style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400),
                      ),
                    ],
                  ],
                ),
              ),
              Semantics(
                button: true,
                label: t.editProfile,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: AppIcon(AppIcons.edit, size: 18, color: colors.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
