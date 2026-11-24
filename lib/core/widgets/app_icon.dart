import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// The app's own SVG icon set (assets/icons): 24px grid, 1.8 stroke, rounded
/// caps, so every icon matches. Use [AppIcon] like Flutter's [Icon].
class AppIcons {
  AppIcons._();

  static const _ui = 'assets/icons/ui';

  static const back = '$_ui/arrow-back.svg';
  static const plus = '$_ui/plus.svg';
  static const minus = '$_ui/minus.svg';
  static const close = '$_ui/close.svg';
  static const closeCircle = '$_ui/close-circle.svg';
  static const check = '$_ui/check.svg';
  static const chevronForward = '$_ui/chevron-forward.svg';
  static const chevronDown = '$_ui/chevron-down.svg';
  static const arrowUpForward = '$_ui/arrow-up-forward.svg';
  static const myLocation = '$_ui/my-location.svg';
  static const store = '$_ui/store.svg';
  static const storeAdd = '$_ui/store-add.svg';
  static const location = '$_ui/location.svg';
  static const locationAdd = '$_ui/location-add.svg';
  static const clock = '$_ui/clock.svg';
  static const calendar = '$_ui/calendar.svg';
  static const eye = '$_ui/eye.svg';
  static const eyeOff = '$_ui/eye-off.svg';
  static const star = '$_ui/star.svg';
  static const starFill = '$_ui/star-fill.svg';
  static const heart = '$_ui/heart.svg';
  static const heartFill = '$_ui/heart-fill.svg';
  static const camera = '$_ui/camera.svg';
  static const edit = '$_ui/edit.svg';
  static const call = '$_ui/call.svg';
  static const phone = '$_ui/phone.svg';
  static const wifi = '$_ui/wifi.svg';
  static const wifiOff = '$_ui/wifi-off.svg';
  static const search = '$_ui/search.svg';
  static const searchOff = '$_ui/search-off.svg';
  static const bell = '$_ui/bell.svg';
  static const lock = '$_ui/lock.svg';
  static const directions = '$_ui/directions.svg';
  static const trash = '$_ui/trash.svg';
  static const medal = '$_ui/medal.svg';
  static const support = '$_ui/support.svg';
  static const tag = '$_ui/tag.svg';
  static const info = '$_ui/info.svg';
  static const filter = '$_ui/filter.svg';
  static const chat = '$_ui/chat.svg';
  static const grid = '$_ui/grid.svg';
  static const shapes = '$_ui/shapes.svg';
  static const briefcase = '$_ui/briefcase.svg';
  static const refresh = '$_ui/refresh.svg';
  static const person = '$_ui/person.svg';
  static const history = '$_ui/history.svg';
  static const map = '$_ui/map.svg';
  static const logout = '$_ui/logout.svg';
  static const fire = '$_ui/fire.svg';
  static const globe = '$_ui/globe.svg';
  static const share = '$_ui/share.svg';
  static const truck = '$_ui/truck.svg';
  static const building = '$_ui/building.svg';
  static const offer = '$_ui/offer.svg';
  static const home = '$_ui/home.svg';

  /// Icons that point "forward/back" and must flip in RTL (Arabic).
  static const directional = {back, chevronForward, arrowUpForward, logout};
}

/// Brand line icons per category, matched by the category name (Arabic or
/// English), so categories look consistent even when their uploaded image
/// is missing or in a different style.
class CategoryIcons {
  CategoryIcons._();

  static const _dir = 'assets/icons/categories';

  static const _rules = <List<String>>[
    ['bank', 'بنك', 'بنوك', 'مكاتب'],
    ['restaurant', 'مطعم', 'مطاعم', 'food'],
    ['car', 'سيار', 'car'],
    ['mosque', 'ديني', 'دينية', 'مسجد', 'religio'],
    ['government', 'حكوم', 'مصالح', 'government'],
    ['entertainment', 'ترفي', 'entertain'],
    ['health', 'صح', 'طب', 'health', 'clinic'],
    ['hotel', 'فناد', 'فندق', 'منتجع', 'hotel'],
    ['education', 'تعليم', 'مدرس', 'education', 'school'],
    ['grocery', 'بقال', 'سوبر', 'grocer'],
    ['furniture', 'منزل', 'أثاث', 'اثاث', 'furniture', 'home supplies'],
    ['sport', 'رياض', 'جيم', 'sport', 'gym'],
    ['bakery', 'فرن', 'أفران', 'حلوي', 'bakery'],
    ['gift', 'هدايا', 'هدية', 'gift'],
    ['shopping', 'تسوق', 'ملابس', 'shop'],
    ['delivery', 'نقل', 'توصيل', 'delivery', 'transport'],
    ['wedding', 'أفراح', 'افراح', 'فرح', 'wedding'],
    ['law', 'محام', 'محاماة', 'law'],
    ['craftsman', 'حرفي', 'craft'],
    ['quran', 'قرآن', 'قران', 'محفظ', 'quran'],
    ['optics', 'بصري', 'نظار', 'optic'],
    ['jobs', 'وظائف', 'وظيفة', 'job'],
    ['real-estate', 'عقار', 'real estate', 'estate'],
    ['plant', 'مشاتل', 'مشتل', 'نبات', 'plant', 'nurser'],
    ['freelance', 'العمل الحر', 'حر', 'freelanc'],
    ['company', 'شركات', 'شركة', 'compan'],
    ['home-business', 'من المنزل', 'from home'],
  ];

  /// Asset for [name], or null when no rule matches (use the server image).
  static String? forName(String? name) {
    final n = (name ?? '').trim().toLowerCase();
    if (n.isEmpty) return null;
    // "From home" must win over the generic "home supplies" (منزل) rule.
    if (n.contains('من المنزل') || n.contains('from home')) return '$_dir/home-business.svg';
    for (final rule in _rules) {
      for (final key in rule.skip(1)) {
        if (n.contains(key)) return '$_dir/${rule.first}.svg';
      }
    }
    return null;
  }
}

/// Drop-in replacement for [Icon] that draws one of [AppIcons].
class AppIcon extends StatelessWidget {
  final String asset;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  const AppIcon(this.asset, {super.key, this.size, this.color, this.semanticLabel});

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final s = size ?? theme.size ?? 24;
    final c = color ?? theme.color ?? Colors.black;
    Widget icon = SvgPicture.asset(
      asset,
      width: s,
      height: s,
      colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
      semanticsLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
    );
    if (AppIcons.directional.contains(asset) && Directionality.of(context) == TextDirection.rtl) {
      icon = Transform.flip(flipX: true, child: icon);
    }
    // Like Icon: keep the glyph at [s] and centred even when the parent
    // forces a bigger box (e.g. a fixed-size Container).
    return SizedBox(width: s, height: s, child: Center(child: SizedBox(width: s, height: s, child: icon)));
  }
}
