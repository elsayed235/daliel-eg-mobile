part of 'fac_imports.dart';

@RoutePage(name: 'FAQRoute')
class FAQ extends StatefulWidget {
  const FAQ({super.key});

  @override
  State<FAQ> createState() => _FAQState();
}

class _FAQState extends State<FAQ> {
  /// 0 = all, 1 = account, 2 = places, 3 = offers.
  int _cat = 0;
  int? _open;

  // (category, question key index) – answers use the same index.
  static const _items = <int>[1, 1, 1, 2, 2, 2, 3, 1];

  List<(String, String)> _qa(BuildContext context) {
    final t = Translate.of(context);
    final q = [t.faq_q1, t.faq_q2, t.faq_q3, t.faq_q4, t.faq_q5, t.faq_q6, t.faq_q7, t.faq_q8];
    final a = [t.faq_a1, t.faq_a2, t.faq_a3, t.faq_a4, t.faq_a5, t.faq_a6, t.faq_a7, t.faq_a8];
    return [
      for (var i = 0; i < q.length; i++)
        if (_cat == 0 || _items[i] == _cat) (q[i], a[i]),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final cats = [t.faq_cat_all, t.faq_cat_account, t.faq_cat_places, t.faq_cat_offers];
    final list = _qa(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(centerTitle: false, title: Text(t.faq_short)),
      body: Column(
        children: [
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: cats.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final selected = i == _cat;
                return GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() {
                      _cat = i;
                      _open = null;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected ? colors.inverseSurface : colors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      border: Border.all(color: selected ? Colors.transparent : colors.borderColor),
                    ),
                    child: Text(
                      cats[i],
                      style: AppTextStyle.s13_w500(color: selected ? colors.onInverseSurface : colors.ink)
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) => _FaqTile(
                question: list[i].$1,
                answer: list[i].$2,
                open: _open == i,
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _open = _open == i ? null : i);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  final String question;
  final String answer;
  final bool open;
  final VoidCallback onTap;

  const _FaqTile({required this.question, required this.answer, required this.open, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: open ? colors.primary.withOpacity(0.35) : Colors.transparent),
        ),
        child: AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      question,
                      style: AppTextStyle.s15_w500(color: colors.ink).copyWith(fontWeight: FontWeight.w600, height: 1.4),
                    ),
                  ),
                  const SizedBox(width: 10),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: open ? colors.primary : colors.primarySoft,
                    ),
                    alignment: Alignment.center,
                    child: AppIcon(open ? AppIcons.minus : AppIcons.plus, size: 16, color: open ? Colors.white : colors.primary),
                  ),
                ],
              ),
              if (open) ...[
                const SizedBox(height: 10),
                Text(
                  answer,
                  style: AppTextStyle.s14_w400(color: colors.textColor).copyWith(height: 1.7),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
