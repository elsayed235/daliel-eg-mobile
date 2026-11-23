part of 'place_details_w_imports.dart';

/// Skeleton that mirrors the real place screen (photo, chips, name, meta,
/// four quick actions, tabs, info card) so content appears in place.
class PlaceDetailsLoadingW extends StatelessWidget {
  const PlaceDetailsLoadingW({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.background,
      body: Stack(
        children: [
          BaseShimmerWidget(
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SkeletonBox(height: 320, width: double.infinity, radius: 0),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SkeletonBox(width: 90, height: 24, radius: 100),
                        const SizedBox(height: 14),
                        const SkeletonBox(width: 220, height: 26),
                        const SizedBox(height: 12),
                        const SkeletonBox(width: 160, height: 14),
                        const SizedBox(height: 10),
                        const SkeletonBox(width: double.infinity, height: 14),
                        const SizedBox(height: 22),
                        Row(
                          children: List.generate(
                            4,
                            (_) => const Expanded(
                              child: Column(
                                children: [
                                  SkeletonBox(width: 56, height: 56, radius: 18),
                                  SizedBox(height: 8),
                                  SkeletonBox(width: 40, height: 10),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 26),
                        const SkeletonBox(width: double.infinity, height: 48, radius: 14),
                        const SizedBox(height: 20),
                        const SkeletonBox(width: double.infinity, height: 130, radius: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Back button stays usable while loading.
          SafeArea(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 8, top: 8),
              child: Material(
                color: Colors.white,
                shape: const CircleBorder(),
                child: IconButton(
                  tooltip: Translate.of(context).back,
                  onPressed: () => AutoRouter.of(context).maybePop(),
                  icon: Icon(Icons.arrow_back_rounded, color: colors.ink),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
