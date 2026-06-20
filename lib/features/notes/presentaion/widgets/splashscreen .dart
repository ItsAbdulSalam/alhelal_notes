// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:notes_app/features/notes/presentaion/pages/login_page.dart';
import 'package:notes_app/features/notes/presentaion/pages/main_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // ── Controllers ──────────────────────────────────────
  late final AnimationController _logoController;
  late final AnimationController _textController;
  late final AnimationController _dotController;

  // ── Logo animations ──────────────────────────────────
  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;
  late final Animation<Offset> _topLeafSlide;
  late final Animation<Offset> _bottomLeafSlide;
  late final Animation<double> _leafOpacity;

  // ── Text animations ───────────────────────────────────
  late final Animation<double> _titleOpacity;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _subtitleOpacity;
  late final Animation<Offset> _subtitleSlide;

  // ── Loading dots ──────────────────────────────────────
  late final Animation<double> _dotsOpacity;

  static const Color _bg = Color(0xFF0F0F0F);
  static const Color _primary = Color(0xFF66BB6A);
  static const Color _primaryDark = Color(0xFF388E3C);
  static const Color _primaryLight = Color(0xFFA5D6A7);

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
    _setupAnimations();
    _startSequence();
  }

  void _setupAnimations() {
    // Logo controller — 1200ms
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // Text controller — 800ms (يبدأ بعد 900ms)
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    // Dots controller — loop
    _dotController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // ── Logo: scale + fade in ──
    _logoScale = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.7, curve: Curves.elasticOut),
      ),
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeIn),
      ),
    );

    // ── Leaves: slide من الخارج للداخل ──
    _topLeafSlide = Tween<Offset>(
      begin: const Offset(0.6, -0.6),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: const Interval(0.1, 0.75, curve: Curves.easeOutCubic),
    ));

    _bottomLeafSlide = Tween<Offset>(
      begin: const Offset(-0.6, 0.6),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: const Interval(0.1, 0.75, curve: Curves.easeOutCubic),
    ));

    _leafOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.1, 0.5, curve: Curves.easeIn),
      ),
    );

    // ── Title: fade + slide up ──
    _titleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOutCubic),
    ));

    // ── Subtitle: fade + slide up (delayed) ──
    _subtitleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.3, 0.9, curve: Curves.easeOut),
      ),
    );

    _subtitleSlide = Tween<Offset>(
      begin: const Offset(0, 0.8),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOutCubic),
    ));

    // ── Dots: fade in ──
    _dotsOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.7, 1.0, curve: Curves.easeIn),
      ),
    );
  }

  Future<void> _startSequence() async {
    // 1. شغّل logo animation
    await _logoController.forward();

    // 2. شغّل text animation
    _textController.forward();

    // 3. شغّل dots loop
    await Future.delayed(const Duration(milliseconds: 400));
    _dotController.repeat();

    // 4. انتظر ثم انتقل
    await Future.delayed(const Duration(milliseconds: 1800));
    _navigate();
  }

  void _navigate() {
    if (!mounted) return;
    final isLoggedIn =
        Supabase.instance.client.auth.currentSession != null;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, animation, _) =>
            isLoggedIn ? const MainPage() : const LoginPage(),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _dotController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          // ── خلفية: دائرة ضوئية خضراء ──
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _logoOpacity,
              builder: (_, _) => Opacity(
                opacity: _logoOpacity.value * 0.15,
                child: Center(
                  child: Container(
                    width: 340,
                    height: 340,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          _primary.withValues(alpha: 0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── المحتوى الرئيسي ──
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo
                AnimatedBuilder(
                  animation: _logoController,
                  builder: (_, _) => FadeTransition(
                    opacity: _logoOpacity,
                    child: ScaleTransition(
                      scale: _logoScale,
                      child: _LogoWidget(
                        topLeafSlide: _topLeafSlide,
                        bottomLeafSlide: _bottomLeafSlide,
                        leafOpacity: _leafOpacity,
                        primary: _primary,
                        primaryDark: _primaryDark,
                        primaryLight: _primaryLight,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Title: Alhelal
                AnimatedBuilder(
                  animation: _textController,
                  builder: (_, _) => FadeTransition(
                    opacity: _titleOpacity,
                    child: SlideTransition(
                      position: _titleSlide,
                      child: ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xFF81C784), Color(0xFF66BB6A)],
                        ).createShader(bounds),
                        child: const Text(
                          'Alhelal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                // Subtitle: NOTES
                AnimatedBuilder(
                  animation: _textController,
                  builder: (_, _) => FadeTransition(
                    opacity: _subtitleOpacity,
                    child: SlideTransition(
                      position: _subtitleSlide,
                      child: _NotesLabel(primary: _primary),
                    ),
                  ),
                ),

                const SizedBox(height: 56),

                // Loading dots
                AnimatedBuilder(
                  animation: _textController,
                  builder: (_, _) => FadeTransition(
                    opacity: _dotsOpacity,
                    child: _LoadingDots(
                      controller: _dotController,
                      color: _primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// Logo Widget — يرسم الـ S shape من ورقتين
// ══════════════════════════════════════════════════════
class _LogoWidget extends StatelessWidget {
  final Animation<Offset> topLeafSlide;
  final Animation<Offset> bottomLeafSlide;
  final Animation<double> leafOpacity;
  final Color primary;
  final Color primaryDark;
  final Color primaryLight;

  const _LogoWidget({
    required this.topLeafSlide,
    required this.bottomLeafSlide,
    required this.leafOpacity,
    required this.primary,
    required this.primaryDark,
    required this.primaryLight,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 110,
      height: 130,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Glow خلف اللوغو
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: primary.withValues(alpha: 0.35),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
              ],
            ),
          ),

          // الورقة العلوية (فاتحة — تجي من اليمين-فوق)
          Positioned(
            top: 0,
            right: 10,
            child: FadeTransition(
              opacity: leafOpacity,
              child: SlideTransition(
                position: topLeafSlide,
                child: Transform.rotate(
                  angle: -0.3,
                  child: Container(
                    width: 52,
                    height: 72,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primaryLight, primary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(8),
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(40),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: primary.withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // الورقة السفلية (غامقة — تجي من اليسار-تحت)
          Positioned(
            bottom: 0,
            left: 10,
            child: FadeTransition(
              opacity: leafOpacity,
              child: SlideTransition(
                position: bottomLeafSlide,
                child: Transform.rotate(
                  angle: -0.3,
                  child: Container(
                    width: 52,
                    height: 72,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primary, primaryDark],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(8),
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(40),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: primaryDark.withValues(alpha: 0.4),
                          blurRadius: 12,
                          offset: const Offset(-2, 4),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// NOTES label بتصميم احترافي
// ══════════════════════════════════════════════════════
class _NotesLabel extends StatelessWidget {
  final Color primary;
  const _NotesLabel({required this.primary});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: primary.withValues(alpha: 0.6), width: 1.5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        'N O T E S',
        style: TextStyle(
          color: primary,
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 5,
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// Loading dots متحركة
// ══════════════════════════════════════════════════════
class _LoadingDots extends StatelessWidget {
  final AnimationController controller;
  final Color color;

  const _LoadingDots({required this.controller, required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            // كل dot له delay مختلف
            final delay = i * 0.25;
            final value = ((controller.value - delay) % 1.0).clamp(0.0, 1.0);
            final opacity = (value < 0.5)
                ? value * 2
                : (1.0 - value) * 2;
            final scale = 0.6 + (opacity * 0.4);

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Transform.scale(
                scale: scale,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: opacity.clamp(0.3, 1.0)),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}