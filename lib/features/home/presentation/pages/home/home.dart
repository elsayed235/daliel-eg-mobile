part of 'home_imports.dart';

@RoutePage()
class Home extends StatefulWidget {
  final int initialIndex;

  const Home({super.key, required this.initialIndex});

  @override
  State<StatefulWidget> createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  late HomeController controller;

  @override
  void initState() {
    controller = HomeController(widget.initialIndex);
    controller.initBottomNav(context, this, widget.initialIndex);
    super.initState();
  }

  @override
  void dispose() {
    controller.mainController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) controller.onBackPressed(context);
        },
        child: ObsValueConsumer<int>(
            observable: controller.homeTabsObs,
            builder: (context, value) {
              return Scaffold(
                extendBody: true,
                // The floating bar stays put (the keyboard covers it) instead of
                // riding above the keyboard; inner screens resize themselves.
                resizeToAvoidBottomInset: false,
                // Fade-through between tabs. TabBarView.animateTo slid through
                // every tab in between (e.g. Home → Profile passed 2 screens).
                body: FadeIndexedStack(
                  index: value,
                  children: controller.buildScreens(context),
                ),
                bottomNavigationBar: _HideWhileTyping(child: BuildHomePersistent(controller: controller)),
              );
            }),
      ),
    );
  }
}


/// Hides the floating bar while the keyboard is up. Some devices resize the
/// whole window for the keyboard (so `viewInsets` stays 0 and the bar rides on
/// top of it); this also treats "a text field has focus and the window got
/// shorter" as keyboard-open.
class _HideWhileTyping extends StatefulWidget {
  final Widget child;

  const _HideWhileTyping({required this.child});

  @override
  State<_HideWhileTyping> createState() => _HideWhileTypingState();
}

class _HideWhileTypingState extends State<_HideWhileTyping> {
  double _tallest = 0;
  double _width = 0;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    // Same width but a much shorter window = the keyboard resized it
    // (rotation changes the width, which resets the reference height).
    if (mq.size.width != _width) {
      _width = mq.size.width;
      _tallest = 0;
    }
    if (mq.size.height > _tallest) _tallest = mq.size.height;
    final resizedByKeyboard = mq.size.height < _tallest - 120;
    final hide = mq.viewInsets.bottom > 0 || resizedByKeyboard;
    return hide ? const SizedBox.shrink() : widget.child;
  }
}
