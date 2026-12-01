import 'dart:math' as math;
import 'package:flutter/material.dart';

enum MindoraBgTheme {
  explore,
  little,
  junior,
}

class Mindora3DBackground extends StatefulWidget {
  final MindoraBgTheme theme;
  final Widget child;

  const Mindora3DBackground({
    super.key,
    required this.theme,
    required this.child,
  });

  @override
  State<Mindora3DBackground> createState() => _Mindora3DBackgroundState();
}

class _Mindora3DBackgroundState extends State<Mindora3DBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Color> get _gradientColors {
    switch (widget.theme) {
      case MindoraBgTheme.explore:
        return const [
          Color(0xFF2E1065),
          Color(0xFF4F46E5),
          Color(0xFF7C3AED),
          Color(0xFFC4B5FD),
        ];
      case MindoraBgTheme.little:
        return const [
          Color(0xFF4C1D95),
          Color(0xFF9333EA),
          Color(0xFFEC4899),
          Color(0xFFFDE68A),
        ];
      case MindoraBgTheme.junior:
        return const [
          Color(0xFF1E1B4B),
          Color(0xFF1D4ED8),
          Color(0xFF4F46E5),
          Color(0xFFBFDBFE),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: _gradientColors,
              stops: const [0.0, 0.35, 0.72, 1.0],
            ),
          ),
        ),
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _MindoraUniqueBgPainter(
                phase: _controller.value,
                theme: widget.theme,
              ),
            );
          },
        ),
        widget.child,
      ],
    );
  }
}

class _MindoraUniqueBgPainter extends CustomPainter {
  final double phase;
  final MindoraBgTheme theme;

  _MindoraUniqueBgPainter({
    required this.phase,
    required this.theme,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final t = phase * 2 * math.pi;

    // 1. Soft glowing aura spot in upper area
    final glowCenter = Offset(
      size.width * (theme == MindoraBgTheme.explore ? 0.50 : 0.80),
      size.height * 0.14 + math.sin(t) * 7,
    );
    final auraColor = theme == MindoraBgTheme.little
        ? const Color(0xFFFFE066)
        : const Color(0xFFE0F2FE);

    final auraPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          auraColor.withValues(alpha: 0.28),
          auraColor.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: glowCenter, radius: 160));
    canvas.drawCircle(glowCenter, 160, auraPaint);

    // 2. 4-point sparkle stars & twinkling dots
    final sparkleAnchors = [
      (x: 0.12, y: 0.12, s: 9.0, p: 0.0),
      (x: 0.88, y: 0.11, s: 10.5, p: 1.2),
      (x: 0.22, y: 0.27, s: 7.5, p: 2.1),
      (x: 0.78, y: 0.24, s: 8.5, p: 3.0),
      (x: 0.50, y: 0.07, s: 9.5, p: 0.7),
      (x: 0.09, y: 0.47, s: 7.0, p: 1.8),
      (x: 0.91, y: 0.49, s: 8.0, p: 2.7),
      (x: 0.34, y: 0.67, s: 6.5, p: 3.6),
      (x: 0.68, y: 0.70, s: 7.5, p: 4.3),
    ];

    for (int i = 0; i < sparkleAnchors.length; i++) {
      final item = sparkleAnchors[i];
      final pulse = 0.4 + 0.6 * (0.5 + 0.5 * math.sin(t * 2 + item.p));
      final dx = math.sin(t + item.p) * 5;
      final dy = math.cos(t * 0.8 + item.p) * 5;
      final pos = Offset(
        size.width * item.x + dx,
        size.height * item.y + dy,
      );

      final sparklePaint = Paint()
        ..color = const Color(0xFFFFF176).withValues(alpha: pulse.clamp(0.2, 0.95));

      _drawFourPointSparkle(canvas, pos, item.s * (0.75 + 0.35 * pulse), sparklePaint);
    }

    // 3. Unique floating 3D toy shapes (rounded block, gem diamond, ring)
    _drawFloatingToyBlock(
      canvas,
      center: Offset(
        size.width * 0.15 + math.cos(t) * 10,
        size.height * 0.22 + math.sin(t) * 11,
      ),
      size: 28,
      angle: math.sin(t) * 0.22,
      color: const Color(0xFFFFD426).withValues(alpha: 0.26),
    );

    _drawFloatingGem(
      canvas,
      center: Offset(
        size.width * 0.85 + math.sin(t + 1.4) * 11,
        size.height * 0.30 + math.cos(t + 1.4) * 10,
      ),
      radius: 17,
      angle: math.cos(t + 1.1) * 0.25,
      color: const Color(0xFF38BDF8).withValues(alpha: 0.26),
    );

    _drawFloatingRing(
      canvas,
      center: Offset(
        size.width * 0.12 + math.sin(t + 2.5) * 9,
        size.height * 0.60 + math.cos(t + 2.5) * 12,
      ),
      radius: 16,
      color: const Color(0xFFF472B6).withValues(alpha: 0.25),
    );

    _drawFloatingToyBlock(
      canvas,
      center: Offset(
        size.width * 0.88 + math.cos(t + 3.4) * 10,
        size.height * 0.64 + math.sin(t + 3.4) * 9,
      ),
      size: 24,
      angle: math.sin(t + 2.0) * -0.20,
      color: const Color(0xFFC084FC).withValues(alpha: 0.28),
    );

    // 4. Drifting soft clouds
    final cloudPaint = Paint()..color = Colors.white.withValues(alpha: 0.18);
    final c1x = size.width * 0.14 + math.sin(t) * 16;
    final c2x = size.width * 0.76 + math.cos(t) * 16;

    _drawSoftCloud(canvas, Offset(c1x, size.height * 0.17), 0.95, cloudPaint);
    _drawSoftCloud(canvas, Offset(c2x, size.height * 0.35), 0.85, cloudPaint);

    // 5. Layered 3D hills at the bottom
    final backHillColor = theme == MindoraBgTheme.little
        ? const Color(0xFF10B981).withValues(alpha: 0.50)
        : theme == MindoraBgTheme.junior
        ? const Color(0xFF0EA5E9).withValues(alpha: 0.42)
        : const Color(0xFF16A34A).withValues(alpha: 0.50);

    final backPath = Path()
      ..moveTo(0, size.height * 0.86)
      ..quadraticBezierTo(
        size.width * 0.28,
        size.height * 0.78 + math.sin(t) * 3,
        size.width * 0.62,
        size.height * 0.86,
      )
      ..quadraticBezierTo(
        size.width * 0.84,
        size.height * 0.90,
        size.width,
        size.height * 0.84,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(backPath, Paint()..color = backHillColor);

    final frontHillColor = theme == MindoraBgTheme.little
        ? const Color(0xFF22C55E).withValues(alpha: 0.78)
        : theme == MindoraBgTheme.junior
        ? const Color(0xFF2563EB).withValues(alpha: 0.52)
        : const Color(0xFF22C55E).withValues(alpha: 0.80);

    final frontPath = Path()
      ..moveTo(0, size.height * 0.91)
      ..quadraticBezierTo(
        size.width * 0.50,
        size.height * 0.83 + math.cos(t) * 3,
        size.width,
        size.height * 0.91,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(frontPath, Paint()..color = frontHillColor);
  }

  void _drawFourPointSparkle(
      Canvas canvas,
      Offset center,
      double radius,
      Paint paint,
      ) {
    final inner = radius * 0.28;
    final path = Path()
      ..moveTo(center.dx, center.dy - radius)
      ..quadraticBezierTo(center.dx, center.dy - inner, center.dx + inner, center.dy - inner)
      ..quadraticBezierTo(center.dx + inner, center.dy, center.dx + radius, center.dy)
      ..quadraticBezierTo(center.dx + inner, center.dy, center.dx + inner, center.dy + inner)
      ..quadraticBezierTo(center.dx, center.dy + inner, center.dx, center.dy + radius)
      ..quadraticBezierTo(center.dx, center.dy + inner, center.dx - inner, center.dy + inner)
      ..quadraticBezierTo(center.dx - inner, center.dy, center.dx - radius, center.dy)
      ..quadraticBezierTo(center.dx - inner, center.dy, center.dx - inner, center.dy - inner)
      ..quadraticBezierTo(center.dx, center.dy - inner, center.dx, center.dy - radius)
      ..close();
    canvas.drawPath(path, paint);
  }

  void _drawFloatingToyBlock(
      Canvas canvas, {
        required Offset center,
        required double size,
        required double angle,
        required Color color,
      }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);

    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset.zero, width: size, height: size),
      Radius.circular(size * 0.28),
    );
    canvas.drawRRect(rect, Paint()..color = color);
    canvas.drawRRect(
      rect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = Colors.white.withValues(alpha: 0.32),
    );
    canvas.restore();
  }

  void _drawFloatingGem(
      Canvas canvas, {
        required Offset center,
        required double radius,
        required double angle,
        required Color color,
      }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);

    final path = Path()
      ..moveTo(0, -radius)
      ..lineTo(radius * 0.85, 0)
      ..lineTo(0, radius)
      ..lineTo(-radius * 0.85, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = Colors.white.withValues(alpha: 0.32),
    );
    canvas.restore();
  }

  void _drawFloatingRing(
      Canvas canvas, {
        required Offset center,
        required double radius,
        required Color color,
      }) {
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.2
        ..color = color,
    );
  }

  void _drawSoftCloud(
      Canvas canvas,
      Offset origin,
      double scale,
      Paint paint,
      ) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(origin.dx, origin.dy, 72 * scale, 22 * scale),
        Radius.circular(14 * scale),
      ),
      paint,
    );
    canvas.drawCircle(
      Offset(origin.dx + 22 * scale, origin.dy - 4 * scale),
      15 * scale,
      paint,
    );
    canvas.drawCircle(
      Offset(origin.dx + 46 * scale, origin.dy - 2 * scale),
      13 * scale,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _MindoraUniqueBgPainter oldDelegate) {
    return oldDelegate.phase != phase || oldDelegate.theme != theme;
  }
}