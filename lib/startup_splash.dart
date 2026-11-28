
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
        child: SafeArea(
          child: SplashContent(),
        ),
      ),
    );
  }
}

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 根据屏幕尺寸动态计算图片大小
        final imageSize = math.min(
          math.min(
            constraints.maxWidth * 0.84,
            constraints.maxHeight * 0.50,
          ),
          420.0,
        );

        final textSize = (constraints.maxWidth * 0.045)
            .clamp(14.0, 20.0)
            .toDouble();

        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 国徽图片：保持原始比例，不裁切
                    Image.asset(
                      'assets/images/national_emblem.png',
                      width: imageSize,
                      height: imageSize,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                    ),

                    const SizedBox(height: 26),

                    // 主标题
                    Text(
                      '中华人民共和国网安部特供',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: const Color(0xFFFFFFFF),
                        fontSize: textSize,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 13),

                    // 非官方说明
                    const Text(
                      '民间恶搞 · 非官方版本',
                      textAlign: TextAlign.center,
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
      },
    );
  }
}
