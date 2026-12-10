import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:ai_storytelling_mobile/core/theme/tt_colors.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_frog.dart';

/// Màn hình Splash hiển thị khi khởi động và kiểm tra phiên đăng nhập: ếch nhảy tại chỗ trong lúc chờ.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static const _hop = Duration(milliseconds: 520);

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final reduce = MediaQuery.disableAnimationsOf(context);

    Widget frog = const TtFrog(mood: TtFrogMood.happy, size: 140);
    // Bóng dưới chân: ếch lên cao thì bóng nhỏ và nhạt đi.
    Widget shadow = Container(
      width: 96,
      height: 14,
      decoration: BoxDecoration(
        color: tt.muted.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(50),
      ),
    );
    if (!reduce) {
      frog = frog
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .moveY(begin: 0, end: -22, duration: _hop, curve: Curves.easeOutCubic)
          .scaleXY(begin: 1, end: 1.04, duration: _hop, curve: Curves.easeOutCubic);
      shadow = shadow
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .scaleXY(begin: 1, end: 0.7, duration: _hop, curve: Curves.easeOutCubic)
          .fade(begin: 1, end: 0.5, duration: _hop);
    }

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Khung SVG của ếch (cao 140 × 1.135) có ~52px trống dưới chân: cắt bớt chiều cao để bóng nằm sát chân.
            SizedBox(
              width: 160,
              height: 125,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  Positioned(bottom: 0, child: shadow),
                  Positioned(top: 0, child: frog),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Đang mở Taletale...',
              style: textTheme.bodyMedium?.copyWith(
                color: tt.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
