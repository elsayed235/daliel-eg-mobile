import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/onboarding/onboarding.dart';
import 'package:video_player/video_player.dart';

/// First-launch onboarding as a 31s narrated film (assets/videos/onboarding.mp4,
/// built in onboarding-video/). "Skip" is there from the first frame; when the
/// film ends the last frame stays up with a "get started" button.
///
/// The film ships inside the app, and the splash calls [warmUp] so the decoder
/// is ready and the first frame is drawn the moment this page opens. If the
/// device cannot play it, the paged [Onboarding] is shown instead.
class OnboardingVideo extends StatefulWidget {
  const OnboardingVideo({super.key});

  /// The full film is 1080x2400, which is past what some older decoders take
  /// (H.264 level 5.0). Those get the 864x1920 copy instead.
  static const _assets = ['assets/videos/onboarding.mp4', 'assets/videos/onboarding_lite.mp4'];

  /// The film's own backdrop, so letterbox bands blend into it. The film is
  /// light in both themes, and so is this page.
  static const _backdrop = Color(0xFFF1F2F4);
  static const _brand = Color(0xFFF26412);
  static const _ink = Color(0xFF111111);

  static VideoPlayerController? _warm;
  static Future<void>? _warming;

  /// Opens the file and prepares the decoder ahead of time. Safe to call more
  /// than once; errors are left for the page to deal with.
  static Future<void> warmUp() => _warming ??= _open();

  static Future<void> _open() async {
    for (final asset in _assets) {
      final controller = VideoPlayerController.asset(asset);
      _warm = controller;
      try {
        await controller.initialize();
        if (!controller.value.hasError) return;
      } catch (_) {}
      if (asset != _assets.last) await controller.dispose();
    }
  }

  @override
  State<OnboardingVideo> createState() => _OnboardingVideoState();
}

class _OnboardingVideoState extends State<OnboardingVideo> with WidgetsBindingObserver {
  VideoPlayerController? _player;
  VideoPlayerController get _video => _player!;
  bool _ready = false;
  bool _ended = false;
  bool _muted = false;
  bool _leaving = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    OnboardingVideo.warmUp().then((_) {
      // This page owns the controller from here on.
      final player = OnboardingVideo._warm!;
      OnboardingVideo._warm = null;
      OnboardingVideo._warming = null;
      if (!mounted) {
        player.dispose();
        return;
      }
      _player = player;
      player.addListener(_onTick);
      _start();
    });
  }

  void _start() {
    if (!mounted) return;
    if (!_video.value.isInitialized || _video.value.hasError) {
      _fallBack();
      return;
    }
    setState(() => _ready = true);
    _video.play();
  }

  void _onTick() {
    final v = _video.value;
    if (v.hasError) {
      _fallBack();
      return;
    }
    if (!v.isInitialized || _ended) return;
    if (v.position >= v.duration - const Duration(milliseconds: 120)) {
      setState(() => _ended = true);
    }
  }

  /// The film could not be played: show the paged onboarding in its place.
  void _fallBack() {
    if (_leaving || !mounted) return;
    _leaving = true;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, __, ___) => const Onboarding(),
        transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_ready || _ended) return;
    if (state == AppLifecycleState.resumed) {
      _video.play();
    } else {
      _video.pause();
    }
  }

  void _toggleSound() {
    HapticFeedback.selectionClick();
    setState(() => _muted = !_muted);
    _player?.setVolume(_muted ? 0 : 1);
  }

  Future<void> _finish() async {
    if (_leaving) return;
    _leaving = true;
    HapticFeedback.lightImpact();
    _player?.pause();
    await Onboarding.markSeen();
    if (!mounted) return;
    // Same exit as the paged onboarding: point the router at home, then pop
    // this imperative route off the top so home is what is revealed.
    final navigator = Navigator.of(context);
    getIt<AppRouter>().replaceAll([Home(initialIndex: 0)]);
    if (navigator.canPop()) navigator.pop();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _player?.removeListener(_onTick);
    _player?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Translate.of(context);
    final padding = MediaQuery.paddingOf(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark
          .copyWith(statusBarColor: Colors.transparent, systemNavigationBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: OnboardingVideo._backdrop,
        body: Stack(
          fit: StackFit.expand,
          children: [
            if (_ready) _Film(controller: _video),
            // ---- top bar: sound on one side, skip on the other
            Positioned(
              top: padding.top + 10,
              left: 16,
              right: 16,
              child: Row(
                children: [
                  _RoundButton(
                    onTap: _toggleSound,
                    child: Icon(
                      _muted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                      size: 20,
                      color: OnboardingVideo._ink,
                    ),
                  ),
                  const Spacer(),
                  AnimatedOpacity(
                    opacity: _ended ? 0 : 1,
                    duration: const Duration(milliseconds: 200),
                    child: IgnorePointer(
                      ignoring: _ended,
                      child: _RoundButton(
                        onTap: _finish,
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Text(
                          t.skip,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: OnboardingVideo._ink,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // ---- bottom: progress while playing, then the way in
            Positioned(
              left: 24,
              right: 24,
              bottom: padding.bottom + 20,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 320),
                switchInCurve: Curves.easeOutCubic,
                transitionBuilder: (child, a) => FadeTransition(
                  opacity: a,
                  child: SlideTransition(
                    position: Tween(begin: const Offset(0, 0.3), end: Offset.zero).animate(a),
                    child: child,
                  ),
                ),
                child: _ended
                    ? SizedBox(
                        key: const ValueKey('go'),
                        width: double.infinity,
                        height: 56,
                        child: TextButton(
                          onPressed: _finish,
                          style: TextButton.styleFrom(
                            backgroundColor: OnboardingVideo._brand,
                            foregroundColor: Colors.white,
                            shape: const StadiumBorder(),
                          ),
                          child: Text(
                            t.get_started,
                            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.white),
                          ),
                        ),
                      )
                    : _ready
                        ? _Progress(key: const ValueKey('bar'), controller: _video)
                        : const SizedBox.shrink(key: ValueKey('none')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The film, fitted to the screen. It is 1080x2400 (9:20) with its content in
/// the middle 1080x1920 and only backdrop in the 240px above and below. So it
/// covers the screen edge to edge on anything from 9:16 to 9:20, cropping only
/// backdrop. On wider screens (tablets) it stops growing once the content
/// would be cut, and the sides are left in the film's own backdrop colour.
class _Film extends StatelessWidget {
  final VideoPlayerController controller;

  const _Film({required this.controller});

  @override
  Widget build(BuildContext context) {
    final size = controller.value.size;
    return LayoutBuilder(
      builder: (context, box) {
        final contain = (box.maxWidth / size.width) < (box.maxHeight / size.height)
            ? box.maxWidth / size.width
            : box.maxHeight / size.height;
        final cover = (box.maxWidth / size.width) > (box.maxHeight / size.height)
            ? box.maxWidth / size.width
            : box.maxHeight / size.height;
        // 2400 / 1920: how far the film may grow before content is cropped.
        const safe = 1.25;
        final scale = cover < contain * safe ? cover : contain * safe;
        return ClipRect(
          child: OverflowBox(
            maxWidth: double.infinity,
            maxHeight: double.infinity,
            child: SizedBox(
              width: size.width * scale,
              height: size.height * scale,
              child: VideoPlayer(controller),
            ),
          ),
        );
      },
    );
  }
}

class _Progress extends StatelessWidget {
  final VideoPlayerController controller;

  const _Progress({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<VideoPlayerValue>(
      valueListenable: controller,
      builder: (context, v, _) {
        final total = v.duration.inMilliseconds;
        final value = total == 0 ? 0.0 : (v.position.inMilliseconds / total).clamp(0.0, 1.0);
        return ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 4,
            backgroundColor: OnboardingVideo._ink.withOpacity(0.10),
            valueColor: const AlwaysStoppedAnimation(OnboardingVideo._brand),
          ),
        );
      },
    );
  }
}

class _RoundButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;
  final EdgeInsets padding;

  const _RoundButton({required this.onTap, required this.child, this.padding = EdgeInsets.zero});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 40,
        constraints: const BoxConstraints(minWidth: 40),
        padding: padding,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.92),
          borderRadius: BorderRadius.circular(40),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 14, offset: const Offset(0, 4))],
        ),
        child: child,
      ),
    );
  }
}
