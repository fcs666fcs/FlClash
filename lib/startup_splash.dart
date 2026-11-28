
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

class StartupSplash extends StatelessWidget {
  const StartupSplash({super.key});

  @override
  Widget build(BuildContext context) {
    return const Directionality(
      textDirection: TextDirection.ltr,
      child: ColoredBox(
        color: Color(0xFF101116),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomPaint(
                  size: Size(240, 160),
                  painter: ChineseFlagPainter(),
                ),

                SizedBox(height: 30),

                Text(
                  '中华人民共和国网安部特供',
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),

                SizedBox(height: 12),

                Text(
                  '政府授权',
                  style: TextStyle(
                    color: Color(0xFF888A96),
                    fontSize: 11,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ChineseFlagPainter extends CustomPainter {
  const ChineseFlagPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();

    canvas.scale(
      size.width / 300,
      size.height / 200,
    );

    // 红色旗面
    final redPaint = Paint()
      ..color = const Color(0xFFDE2910);

    canvas.drawRect(
      const Rect.fromLTWH(0, 0, 300, 200),
      redPaint,
    );

    const yellow = Color(0xFFFFDE00);

    // 大五角星
    _drawStar(
      canvas,
      const Offset(50, 50),
      30,
      yellow,
      -math.pi / 2,
    );

    // 四颗小五角星，星尖朝向大星
    const smallStars = [
      Offset(100, 20),
      Offset(120, 40),
      Offset(120, 70),
      Offset(100, 90),
    ];

    for (final center in smallStars) {
      final angle = math.atan2(
        50 - center.dy,
        50 - center.dx,
      );

      _drawStar(
        canvas,
        center,
        10,
        yellow,
        angle,
      );
    }

    canvas.restore();
  }

  void _drawStar(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
    double startAngle,
  ) {
    final path = Path();

    for (int i = 0; i < 10; i++) {
      final currentRadius =
          i.isEven ? radius : radius * 0.38;

      final angle = startAngle + i * math.pi / 5;

      final point = Offset(
        center.dx + math.cos(angle) * currentRadius,
        center.dy + math.sin(angle) * currentRadius,
      );

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    path.close();

    canvas.drawPath(
      path,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant ChineseFlagPainter oldDelegate) {
    return false;
  }
}
