import 'dart:math';
import 'package:flutter/material.dart';
import 'dart:ui' show ImageFilter; // keep only what is needed

class TiltAvatar extends StatefulWidget {
  final double size;
  final String image;

  const TiltAvatar({
    super.key,
    required this.size,
    required this.image,
  });

  @override
  State<TiltAvatar> createState() => _TiltAvatarState();
}

class _TiltAvatarState extends State<TiltAvatar>
    with SingleTickerProviderStateMixin {
  double rotateX = 0;
  double rotateY = 0;
  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  void _onHover(PointerEvent event) {
    final hoverX = (event.localPosition.dy - widget.size) / 18;
    final hoverY = (event.localPosition.dx - widget.size) / 18;

    setState(() {
      rotateX = hoverX;
      rotateY = -hoverY;
    });
  }

  void _reset() {
    setState(() {
      rotateX = 0;
      rotateY = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: _onHover,
      onExit: (_) => _reset(),
      child: AnimatedBuilder(
        animation: _floatController,
        builder: (context, child) {
          final floatOffset = sin(_floatController.value * 2 * pi) * 6;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            transform: Matrix4.identity()
              ..rotateX(rotateX * 0.035)
              ..rotateY(rotateY * 0.035)
              ..translate(0.0, floatOffset, 0.0), // SAFE (not deprecated)
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer neon glow ring
                Container(
                  width: widget.size * 2.2,
                  height: widget.size * 2.2,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.blueAccent.withValues(alpha: 0.35),
                        Colors.cyanAccent.withValues(alpha: 0.18),
                        Colors.transparent,
                      ],
                      stops: const [0.2, 0.55, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.cyanAccent.withValues(alpha: 0.45),
                        blurRadius: 40,
                        spreadRadius: 6,
                      ),
                    ],
                  ),
                ),

                // Glass morph border
                ClipRRect(
                  borderRadius: BorderRadius.circular(widget.size),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      width: widget.size * 2.05,
                      height: widget.size * 2.05,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withValues(alpha: 0.08),
                            Colors.white.withValues(alpha: 0.02),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(
                          width: 1.6,
                          color: Colors.cyanAccent.withValues(alpha: 0.45),
                        ),
                      ),
                    ),
                  ),
                ),

                // Main avatar with rim shadow
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blueAccent.withValues(alpha: 0.35),
                        blurRadius: 35,
                        spreadRadius: 3,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: widget.size,
                    backgroundImage: AssetImage(widget.image),
                    backgroundColor: Colors.transparent,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
