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
  static const list = '$_ui/list.svg';
  static const layers = '$_ui/layers.svg';
  static const document = '$_ui/document.svg';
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
  static const settings = '$_ui/settings.svg';
  static const arrowForward = '$_ui/arrow-forward.svg';
  static const sun = '$_ui/sun.svg';
  static const moon = '$_ui/moon.svg';
  static const monitor = '$_ui/monitor.svg';

  /// Icons that point "forward/back" and must flip in RTL (Arabic).
  static const directional = {back, chevronForward, arrowUpForward, logout, arrowForward};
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

  /// Two-tone colored graphic for [name] (own colour per category), or null.
  static String? artFor(String? name) {
    final line = forName(name);
    if (line == null) return null;
    return line.replaceFirst('/categories/', '/categories_color/');
  }

  /// Soft background tint that matches the category graphic.
  static Color? tintFor(String? name) {
    final line = forName(name);
    if (line == null) return null;
    final key = line.split('/').last.replaceAll('.svg', '');
    return _tints[key];
  }

  static const _tints = <String, Color>{
    'bank': Color(0xFFDBEAFE),
    'restaurant': Color(0xFFFFEDD5),
    'car': Color(0xFFCCFBF1),
    'mosque': Color(0xFFDCFCE7),
    'government': Color(0xFFE0E7FF),
    'entertainment': Color(0xFFF3E8FF),
    'health': Color(0xFFFFE4E6),
    'hotel': Color(0xFFE0F2FE),
    'company': Color(0xFFE2E8F0),
    'education': Color(0xFFE0E7FF),
    'grocery': Color(0xFFECFCCB),
    'furniture': Color(0xFFFEF3C7),
    'sport': Color(0xFFFFEDD5),
    'bakery': Color(0xFFFEF3C7),
    'gift': Color(0xFFFCE7F3),
    'delivery': Color(0xFFCCFBF1),
    'wedding': Color(0xFFFFE4E6),
    'law': Color(0xFFE2E8F0),
    'craftsman': Color(0xFFFEF9C3),
    'quran': Color(0xFFDCFCE7),
    'optics': Color(0xFFCFFAFE),
    'real-estate': Color(0xFFDBEAFE),
    'plant': Color(0xFFDCFCE7),
    'freelance': Color(0xFFEDE9FE),
    'shopping': Color(0xFFFAE8FF),
    'jobs': Color(0xFFFEF3C7),
    'home-business': Color(0xFFFFEDD5),
  };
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
      // Colored category graphics keep their own colours.
      colorFilter: asset.contains('/categories_color/') ? null : ColorFilter.mode(c, BlendMode.srcIn),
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

/// A category's colored graphic in its tinted disc (falls back to the line
/// icon in the brand colour, or [fallback], when the name isn't known).
class CategoryArt extends StatelessWidget {
  final String? name;
  final double size;
  final bool disc;
  final Widget? fallback;

  const CategoryArt({super.key, required this.name, this.size = 40, this.disc = true, this.fallback});

  @override
  Widget build(BuildContext context) {
    final art = CategoryIcons.artFor(name);
    final tint = CategoryIcons.tintFor(name);
    final Widget glyph = art != null
        ? SvgPicture.asset(art, width: size * 0.6, height: size * 0.6)
        : (fallback ?? AppIcon(AppIcons.shapes, size: size * 0.5, color: Theme.of(context).colorScheme.primary));
    if (!disc) return SizedBox(width: size, height: size, child: Center(child: glyph));
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tint ?? Theme.of(context).colorScheme.primaryContainer,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: glyph,
    );
  }
}
