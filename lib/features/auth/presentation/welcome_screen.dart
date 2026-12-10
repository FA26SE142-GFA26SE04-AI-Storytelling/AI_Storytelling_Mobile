import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:ai_storytelling_mobile/core/theme/tt_colors.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_button.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_frog.dart';

/// Màn chào khi chưa đăng nhập: ếch, tên app, câu chào (giống trang chủ web)
/// và 3 lối vào. Nút nằm ở nửa dưới cho vừa tầm ngón cái.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            // Giới hạn chiều cao để tablet không bị hở lớn giữa nội dung và nút.
            constraints: const BoxConstraints(maxWidth: 480, maxHeight: 820),
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                    child: Column(
                      children: [
                        const Spacer(),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 190,
                              height: 190,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: tt.gold.withValues(
                                  alpha: isDark ? 0.15 : 0.3,
                                ),
                              ),
                            ),
                            const TtFrog(mood: TtFrogMood.happy, size: 150),
                          ],
                        ).animate().scale(
                              begin: const Offset(0.85, 0.85),
                              duration: 450.ms,
                              curve: Curves.easeOutBack,
                            ),
                        const SizedBox(height: 20),
                        Text(
                          'Taletale',
                          style: textTheme.displaySmall?.copyWith(
                            color: tt.primaryStrong,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text.rich(
                          TextSpan(
                            text: 'Mỗi câu chuyện,\nmột khoảnh khắc ',
                            children: [
                              TextSpan(
                                text: 'bên con.',
                                style: TextStyle(color: tt.goldDeep),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                          style: textTheme.headlineMedium,
                        ),
                        const Spacer(),
                        const SizedBox(height: 24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TtButton(
                              label: 'Đăng nhập',
                              icon: Icons.login_rounded,
                              expanded: true,
                              onPressed: () => context.push('/login'),
                            ),
                            const SizedBox(height: 12),
                            TtButton(
                              label: 'Tạo tài khoản',
                              icon: Icons.person_add_alt_1_rounded,
                              variant: TtButtonVariant.secondary,
                              expanded: true,
                              onPressed: () => context.push('/register'),
                            ),
                            const SizedBox(height: 8),
                            TextButton.icon(
                              onPressed: () => context.push('/kid-entry'),
                              icon: const Icon(Icons.qr_code_scanner_rounded),
                              label: const Text('Bé vào đọc'),
                              style: TextButton.styleFrom(
                                minimumSize: const Size(0, 52),
                                iconSize: 22,
                                textStyle: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        )
                            .animate()
                            .fadeIn(delay: 200.ms, duration: 350.ms)
                            .slideY(begin: 0.15, end: 0),
                      ],
                    ),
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
