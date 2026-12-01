
import 'package:flutter/material.dart';

class MindoraMascots extends StatelessWidget {
  const MindoraMascots({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 190,
      child: CustomPaint(
        painter: _MascotsPainter(),
      ),
    );
  }
}

class _MascotsPainter extends CustomPainter {
  final Paint _paint = Paint()..isAntiAlias = true;

  void oval(Canvas canvas, double x, double y, double w,
      double h, Color color) {
    _paint.color = color;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(x, y),
        width: w,
        height: h,
      ),
      _paint,
    );
  }

  void circle(Canvas canvas, double x, double y,
      double r, Color color) {
    _paint.color = color;
    canvas.drawCircle(Offset(x, y), r, _paint);
  }

  void roundRect(Canvas canvas, Rect rect,
      double radius, Color color) {
    _paint.color = color;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        rect,
        Radius.circular(radius),
      ),
      _paint,
    );
  }

  void path(Canvas canvas, List<Offset> points,
      Color color, {bool close = false}) {
    final p = Path()..moveTo(points.first.dx, points.first.dy);

    for (final point in points.skip(1)) {
      p.lineTo(point.dx, point.dy);
    }

    if (close) p.close();

    _paint
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawPath(p, _paint);
  }

  void drawBoy(Canvas canvas) {
    // Backpack
    roundRect(
      canvas,
      const Rect.fromLTRB(24, 91, 83, 166),
      22,
      const Color(0xFFFFB52E),
    );

    // Body and purple hoodie
    roundRect(
      canvas,
      const Rect.fromLTRB(28, 105, 145, 190),
      38,
      const Color(0xFF7138D8),
    );

    // Hoodie pocket
    roundRect(
      canvas,
      const Rect.fromLTRB(60, 145, 116, 180),
      13,
      const Color(0xFF5424B7),
    );

    // Neck
    roundRect(
      canvas,
      const Rect.fromLTRB(69, 87, 103, 123),
      13,
      const Color(0xFFFFC38E),
    );

    // Ears
    circle(canvas, 42, 76, 15, const Color(0xFFFFC38E));
    circle(canvas, 127, 76, 15, const Color(0xFFFFC38E));

    // Face
    oval(canvas, 84, 70, 96, 112,
        const Color(0xFFFFC38E));

    // Hair
    path(canvas, [
      const Offset(37, 67),
      const Offset(34, 44),
      const Offset(51, 30),
      const Offset(48, 15),
      const Offset(76, 25),
      const Offset(95, 9),
      const Offset(111, 28),
      const Offset(137, 26),
      const Offset(137, 63),
      const Offset(119, 49),
      const Offset(98, 54),
      const Offset(72, 46),
      const Offset(53, 65),
    ], const Color(0xFF493020), close: true);

    // Eyes
    oval(canvas, 66, 72, 13, 19, Colors.white);
    oval(canvas, 103, 72, 13, 19, Colors.white);
    circle(canvas, 68, 73, 6, const Color(0xFF241914));
    circle(canvas, 105, 73, 6, const Color(0xFF241914));
    circle(canvas, 70, 70, 2, Colors.white);
    circle(canvas, 107, 70, 2, Colors.white);

    // Eyebrows
    roundRect(
      canvas,
      const Rect.fromLTRB(57, 56, 74, 60),
      3,
      const Color(0xFF493020),
    );
    roundRect(
      canvas,
      const Rect.fromLTRB(96, 56, 113, 60),
      3,
      const Color(0xFF493020),
    );

    // Cheeks
    oval(canvas, 52, 91, 16, 9,
        const Color(0xFFFF8D9C));
    oval(canvas, 116, 91, 16, 9,
        const Color(0xFFFF8D9C));

    // Smile
    _paint
      ..color = const Color(0xFF71352B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final smile = Path()
      ..moveTo(72, 96)
      ..quadraticBezierTo(85, 111, 98, 96);

    canvas.drawPath(smile, _paint);
    _paint.style = PaintingStyle.fill;

    // Yellow M star
    circle(canvas, 86, 146, 13, const Color(0xFFFFD43B));

    // Hair shine
    oval(canvas, 76, 29, 22, 5,
        const Color(0xFF76503B));
  }

  void drawPanda(Canvas canvas) {
    // Purple scarf/body
    roundRect(
      canvas,
      const Rect.fromLTRB(211, 109, 337, 190),
      37,
      const Color(0xFF7040D9),
    );

    // Panda body
    oval(canvas, 276, 139, 105, 91, Colors.white);

    // Ears
    circle(canvas, 236, 44, 25, const Color(0xFF24232C));
    circle(canvas, 316, 44, 25, const Color(0xFF24232C));

    circle(canvas, 236, 44, 12, const Color(0xFF77717C));
    circle(canvas, 316, 44, 12, const Color(0xFF77717C));

    // Head
    oval(canvas, 276, 78, 116, 108, Colors.white);

    // Eye patches
    oval(canvas, 250, 78, 31, 42,
        const Color(0xFF292832));
    oval(canvas, 302, 78, 31, 42,
        const Color(0xFF292832));

    // Eyes
    circle(canvas, 252, 79, 9, Colors.white);
    circle(canvas, 304, 79, 9, Colors.white);
    circle(canvas, 253, 80, 5, Colors.black);
    circle(canvas, 305, 80, 5, Colors.black);
    circle(canvas, 255, 77, 2, Colors.white);
    circle(canvas, 307, 77, 2, Colors.white);

    // Nose
    oval(canvas, 278, 101, 19, 13,
        const Color(0xFF24232C));

    // Smile
    _paint
      ..color = const Color(0xFF29232B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final smile = Path()
      ..moveTo(278, 108)
      ..quadraticBezierTo(267, 126, 258, 111)
      ..moveTo(278, 108)
      ..quadraticBezierTo(289, 126, 298, 111);

    canvas.drawPath(smile, _paint);
    _paint.style = PaintingStyle.fill;

    // Cheeks
    oval(canvas, 234, 104, 18, 10,
        const Color(0xFFFFA4B2));
    oval(canvas, 320, 104, 18, 10,
        const Color(0xFFFFA4B2));

    // Purple scarf knot
    path(canvas, [
      const Offset(257, 120),
      const Offset(294, 120),
      const Offset(279, 151),
    ], const Color(0xFF5425B9), close: true);

    // Yellow M badge
    circle(canvas, 278, 139, 11, const Color(0xFFFFD43B));

    // Paw
    circle(canvas, 328, 143, 17, Colors.white);
    oval(canvas, 328, 143, 10, 13,
        const Color(0xFF292832));
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();

    canvas.scale(size.width / 360, size.height / 190);

    // Soft ground shadow
    oval(
      canvas, 180, 181, 300, 15,
      const Color(0x223B2380),
    );

    drawBoy(canvas);
    drawPanda(canvas);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
