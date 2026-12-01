import 'package:flutter/material.dart';

class Mindora3DToyCard extends StatefulWidget {
  final Widget child;
  final List<Color> gradientColors;
  final Color lipColor;
  final Color borderColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const Mindora3DToyCard({
    super.key,
    required this.child,
    required this.gradientColors,
    required this.lipColor,
    this.borderColor = Colors.white,
    this.borderRadius = 26,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  @override
  State<Mindora3DToyCard> createState() => _Mindora3DToyCardState();
}

class _Mindora3DToyCardState extends State<Mindora3DToyCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (widget.onTap == null || _pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    const lipHeight = 7.0;
    final topOffset = _pressed ? lipHeight - 1.5 : 0.0;
    final activeLip = _pressed ? 1.5 : lipHeight;

    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 90),
        curve: Curves.easeOut,
        margin: EdgeInsets.only(top: topOffset),
        padding: const EdgeInsets.only(bottom: 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          boxShadow: [
            BoxShadow(
              color: widget.lipColor,
              offset: Offset(0, activeLip),
              blurRadius: 0,
            ),
            BoxShadow(
              color: const Color(0x2E0F172A),
              offset: Offset(0, activeLip + 6),
              blurRadius: 16,
            ),
          ],
        ),
        child: Container(
          padding: widget.padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: widget.gradientColors,
            ),
            border: Border.all(
              color: widget.borderColor.withValues(alpha: 0.9),
              width: 2.2,
            ),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}