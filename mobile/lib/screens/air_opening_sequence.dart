import 'dart:async';

import 'package:flutter/material.dart';

/// One-time cinematic AIR identity reveal shown before the app workspace.
class AirOpeningSequence extends StatefulWidget {
  const AirOpeningSequence({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<AirOpeningSequence> createState() => _AirOpeningSequenceState();
}

class _AirOpeningSequenceState extends State<AirOpeningSequence>
    with TickerProviderStateMixin {
  late final AnimationController _timeline = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 6200),
  )..forward();

  late final Animation<double> _a = CurvedAnimation(
    parent: _timeline,
    curve: const Interval(0.12, 0.34, curve: Curves.easeOutCubic),
  );
  late final Animation<double> _i = CurvedAnimation(
    parent: _timeline,
    curve: const Interval(0.34, 0.55, curve: Curves.easeOutCubic),
  );
  late final Animation<double> _r = CurvedAnimation(
    parent: _timeline,
    curve: const Interval(0.55, 0.76, curve: Curves.easeOutCubic),
  );
  late final Animation<double> _tagline = CurvedAnimation(
    parent: _timeline,
    curve: const Interval(0.78, 0.96, curve: Curves.easeOut),
  );

  @override
  void initState() {
    super.initState();
    _timeline.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Timer(const Duration(milliseconds: 650), () {
          if (mounted) widget.onFinished();
        });
      }
    });
  }

  @override
  void dispose() {
    _timeline.dispose();
    super.dispose();
  }

  Widget _letter(String value, Animation<double> animation) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, .22),
          end: Offset.zero,
        ).animate(animation),
        child: Text(
          value,
          style: const TextStyle(
            fontSize: 104,
            height: 1,
            fontWeight: FontWeight.w300,
            letterSpacing: 3,
            color: Color(0xFFE8C77D),
            shadows: [
              Shadow(color: Color(0x99D6A94D), blurRadius: 28),
              Shadow(color: Color(0x66FFFFFF), blurRadius: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050914),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -.12),
                radius: 1.05,
                colors: [
                  Color(0xFF18243A),
                  Color(0xFF0A1222),
                  Color(0xFF030711),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _StarFieldPainter()),
            ),
          ),
          Center(
            child: AnimatedBuilder(
              animation: _timeline,
              builder: (context, _) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _letter('A', _a),
                      const SizedBox(width: 5),
                      _letter('I', _i),
                      const SizedBox(width: 5),
                      _letter('R', _r),
                    ],
                  ),
                  const SizedBox(height: 24),
                  FadeTransition(
                    opacity: _tagline,
                    child: const Text(
                      'ANALYTICAL INVESTMENT RESEARCH',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFD7BD83),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 3.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  FadeTransition(
                    opacity: _tagline,
                    child: Container(
                      width: 150,
                      height: 1,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            Color(0xFFD9B66D),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 34,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _tagline,
              child: const Text(
                'INSIGHT. PRECISION. DISCIPLINE.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF8290A5),
                  fontSize: 8,
                  letterSpacing: 2.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StarFieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0x99D7C18D);
    for (var i = 0; i < 90; i++) {
      final x = ((i * 73.17) % 997) / 997 * size.width;
      final y = ((i * 139.31) % 991) / 991 * size.height;
      final radius = i % 11 == 0 ? 1.25 : .55;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
