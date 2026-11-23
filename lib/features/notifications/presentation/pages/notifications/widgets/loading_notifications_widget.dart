part of 'notifications_widgets_imports.dart';

class LoadingNotifyItem extends StatelessWidget {
  const LoadingNotifyItem({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.borderColor),
      ),
      child: const BaseShimmerWidget(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBox(width: 42, height: 42, radius: 14),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkeletonBox(height: 12),
                  SizedBox(height: 8),
                  SkeletonBox(height: 12, width: 160),
                  SizedBox(height: 10),
                  SkeletonBox(height: 10, width: 70),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
