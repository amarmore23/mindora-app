import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

class MindoraLightSplashScreen extends StatefulWidget {
  final Widget nextScreen;
  final String createdByText;
  final String assetPath;

  const MindoraLightSplashScreen({
    super.key,
    required this.nextScreen,
    this.createdByText = 'Created by Team AASS',
    this.assetPath = 'assets/images/mindora_logo_3d.png',
  });

  @override
  State<MindoraLightSplashScreen> createState() =>
      _MindoraLightSplashScreenState();
}

class _MindoraLightSplashScreenState extends State<MindoraLightSplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entryController;
  late final AnimationController _loopController;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  double _progress = 0.0;
  bool _navigated = false;
  Timer? _progressTimer;

  @override
  void initState() {
    super.initState();

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..forward();

    _loopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    )..repeat();

    _scaleAnim = CurvedAnimation(
      parent: _entryController,
      curve: Curves.easeOutBack,
    );

    _fadeAnim = CurvedAnimation(
      parent: _entryController,
      curve: Curves.easeIn,
    );

    // ~3 seconds tak smoothly chalega
    const totalMs = 3000;
    const tickMs = 50;
    const step = tickMs / totalMs;

    _progressTimer = Timer.periodic(
      const Duration(milliseconds: tickMs),
          (timer) {
        if (!mounted || _navigated) {
          timer.cancel();
          return;
        }
        setState(() {
          _progress = (_progress + step).clamp(0.0, 1.0);
        });
        if (_progress >= 1.0) {
          timer.cancel();
          _goNext();
        }
      },
    );
  }

  void _goNext() {
    if (_navigated || !mounted) return;
    _navigated = true;
    _progressTimer?.cancel();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) => widget.nextScreen,
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  void dispose() {
    _progressTimer?.cancel();
    _entryController.dispose();
    _loopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final logoSize = math.min(size.width * 0.62, 248.0);

    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _goNext,
        child: _SplashMagicBackground(
          controller: _loopController,
          child: SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: ScaleTransition(
                scale: _scaleAnim,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 18, 22, 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Top Pill Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1B4B).withValues(alpha: 0.42),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.72),
                            width: 1.5,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x2E0F172A),
                              offset: Offset(0, 5),
                              blurRadius: 12,
                            ),
                          ],
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.auto_awesome_rounded,
                              color: Color(0xFFFFE066),
                              size: 16,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'AGES 1 – 10  •  PLAY & DISCOVER',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.1,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Center 3D Logo Showcase + Tagline
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedBuilder(
                            animation: _loopController,
                            builder: (context, child) {
                              final angle = _loopController.value * 2 * math.pi;
                              final dy = math.sin(angle) * 8;
                              final tilt = math.cos(angle) * 0.03;
                              return Transform.translate(
                                offset: Offset(0, dy),
                                child: Transform.rotate(
                                  angle: tilt,
                                  child: child,
                                ),
                              );
                            },
                            child: Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.center,
                              children: [
                                // Warm & Cosmic Aura Glow
                                Container(
                                  width: logoSize + 52,
                                  height: logoSize + 52,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: RadialGradient(
                                      colors: [
                                        const Color(0xFFFFE066)
                                            .withValues(alpha: 0.45),
                                        const Color(0xFFEC4899)
                                            .withValues(alpha: 0.18),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),

                                // Glossy 3D Logo Frame
                                Container(
                                  width: logoSize,
                                  height: logoSize,
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(42),
                                    gradient: const LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0xFFFFE066),
                                        Color(0xFFC4B5FD),
                                        Color(0xFF6D28D9),
                                      ],
                                    ),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 3,
                                    ),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0x4A1E1B4B),
                                        offset: Offset(0, 14),
                                        blurRadius: 24,
                                      ),
                                      BoxShadow(
                                        color: Color(0xFF4C1D95),
                                        offset: Offset(0, 6),
                                        blurRadius: 0,
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(38),
                                    child: Image.asset(
                                      widget.assetPath,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                // Floating Rocket Badge
                                Positioned(
                                  top: -8,
                                  right: -6,
                                  child: Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFFFFE066),
                                          Color(0xFFFF9F1C),
                                        ],
                                      ),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.5,
                                      ),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x380F172A),
                                          offset: Offset(0, 6),
                                          blurRadius: 12,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.rocket_launch_rounded,
                                      color: Colors.white,
                                      size: 23,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 22),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(999),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x2E0F172A),
                                  offset: Offset(0, 5),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: const Text(
                              'Where curiosity comes alive',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFF312E81),
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Bottom Progress Bar + Created by Team AASS
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 12,
                            width: double.infinity,
                            constraints: const BoxConstraints(maxWidth: 340),
                            padding: const EdgeInsets.all(2.5),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.30),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.68),
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: FractionallySizedBox(
                                  widthFactor: _progress.clamp(0.06, 1.0),
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xFFFFE066),
                                          Color(0xFFFF9F1C),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E1B4B).withValues(alpha: 0.50),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.52),
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x280F172A),
                                  offset: Offset(0, 5),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: Text(
                              widget.createdByText,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFFFFE066),
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                fontStyle: FontStyle.italic,
                                letterSpacing: 0.7,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SplashMagicBackground extends StatelessWidget {
  final AnimationController controller;
  final Widget child;

  const _SplashMagicBackground({
    required this.controller,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Vibrant cosmic-violet to royal-blue gradient
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF31105F),
                Color(0xFF5B21B6),
                Color(0xFF4338CA),
                Color(0xFF2563EB),
              ],
              stops: [0.0, 0.36, 0.72, 1.0],
            ),
          ),
        ),

        // Animated floating orbs, twinkling stars & 3D hills
        AnimatedBuilder(
          animation: controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _SplashMagicPainter(phase: controller.value),
            );
          },
        ),

        child,
      ],
    );
  }
}

class _SplashMagicPainter extends CustomPainter {
  final double phase;

  _SplashMagicPainter({required this.phase});

  @override
  void paint(Canvas canvas, Size size) {
    final t = phase * 2 * math.pi;

    // Soft top-right golden glow
    final topGlowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFFFE066).withValues(alpha: 0.24),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.85, size.height * 0.14),
          radius: size.width * 0.45,
        ),
      );
    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.14),
      size.width * 0.45,
      topGlowPaint,
    );

    // Floating 3D-like translucent bubbles/orbs
    final orbs = [
      (
      x: size.width * 0.16,
      y: size.height * 0.22,
      r: 22.0,
      dx: math.sin(t) * 10,
      dy: math.cos(t) * 8,
      color: const Color(0xFFF472B6).withValues(alpha: 0.24),
      ),
      (
      x: size.width * 0.84,
      y: size.height * 0.34,
      r: 28.0,
      dx: math.cos(t + 1.2) * 12,
      dy: math.sin(t + 1.2) * 9,
      color: const Color(0xFF38BDF8).withValues(alpha: 0.22),
      ),
      (
      x: size.width * 0.14,
      y: size.height * 0.66,
      r: 18.0,
      dx: math.sin(t + 2.4) * 9,
      dy: math.cos(t + 2.4) * 10,
      color: const Color(0xFFFFE066).withValues(alpha: 0.24),
      ),
      (
      x: size.width * 0.86,
      y: size.height * 0.68,
      r: 24.0,
      dx: math.cos(t + 3.5) * 10,
      dy: math.sin(t + 3.5) * 8,
      color: const Color(0xFFC084FC).withValues(alpha: 0.26),
      ),
    ];

    for (final orb in orbs) {
      final center = Offset(orb.x + orb.dx, orb.y + orb.dy);
      canvas.drawCircle(
        center,
        orb.r,
        Paint()..color = orb.color,
      );
      canvas.drawCircle(
        Offset(center.dx - orb.r * 0.28, center.dy - orb.r * 0.28),
        orb.r * 0.24,
        Paint()..color = Colors.white.withValues(alpha: 0.35),
      );
    }

    // Twinkling stars
    final stars = [
      Offset(size.width * 0.24, size.height * 0.13),
      Offset(size.width * 0.72, size.height * 0.10),
      Offset(size.width * 0.10, size.height * 0.46),
      Offset(size.width * 0.90, size.height * 0.50),
      Offset(size.width * 0.30, size.height * 0.78),
      Offset(size.width * 0.74, size.height * 0.79),
    ];

    for (int i = 0; i < stars.length; i++) {
      final twinkle = 0.35 + 0.65 * (0.5 + 0.5 * math.sin(t * 2 + i * 1.4));
      final radius = 2.4 + twinkle * 2.2;
      canvas.drawCircle(
        stars[i],
        radius,
        Paint()..color = const Color(0xFFFFF176).withValues(alpha: twinkle),
      );
    }

    // Layered playful 3D hills at bottom
    final backHill = Path()
      ..moveTo(0, size.height * 0.86)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.79,
        size.width * 0.72,
        size.height * 0.85,
      )
      ..quadraticBezierTo(
        size.width * 0.88,
        size.height * 0.88,
        size.width,
        size.height * 0.83,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      backHill,
      Paint()..color = const Color(0xFF10B981).withValues(alpha: 0.55),
    );

    final frontHill = Path()
      ..moveTo(0, size.height * 0.90)
      ..quadraticBezierTo(
        size.width * 0.52,
        size.height * 0.84,
        size.width,
        size.height * 0.90,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      frontHill,
      Paint()..color = const Color(0xFF22C55E).withValues(alpha: 0.78),
    );
  }

  @override
  bool shouldRepaint(covariant _SplashMagicPainter oldDelegate) {
    return oldDelegate.phase != phase;
  }
}