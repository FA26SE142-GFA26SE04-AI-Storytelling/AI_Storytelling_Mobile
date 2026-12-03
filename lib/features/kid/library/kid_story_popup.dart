import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../core/widgets/tt_frog.dart';
import '../../../models/child_reading_dto.dart';

/// Lựa chọn của bé khi mở popup chi tiết truyện.
enum KidStoryChoice { fromStart, continueReading }

/// Hiển thị popup chọn cách đọc truyện (đọc tiếp / đọc từ đầu / đọc truyện).
Future<KidStoryChoice?> showKidStoryPopup(
  BuildContext context,
  ChildStory story,
) {
  return showDialog<KidStoryChoice>(
    context: context,
    barrierDismissible: true,
    builder: (dialogContext) => Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: _KidStoryPopupBody(story: story),
      ),
    ),
  );
}

class _KidStoryPopupBody extends StatelessWidget {
  const _KidStoryPopupBody({required this.story});

  final ChildStory story;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final hasPageTrack =
        story.inProgress &&
        story.lastPage != null &&
        story.totalPages != null &&
        story.totalPages! > 0;
    final hasCompletion = story.completionPercent != null;

    return KidPanel(
      borderColor: tt.gold,
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Hàng tiêu đề + nút đóng
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    story.title,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: tt.text,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                  tooltip: 'Đóng',
                  color: tt.muted,
                ),
              ],
            ),

            // 2. Đường trang + chú ếch TtFrog đứng trên trang hiện tại
            if (hasPageTrack) ...[
              const SizedBox(height: 14),
              _PageProgressTrack(
                lastPage: story.lastPage!,
                totalPages: story.totalPages!,
              ),
            ],

            // 3. Thanh hoàn thành có animation
            if (hasCompletion) ...[
              const SizedBox(height: 14),
              _CompletionBar(percent: story.completionPercent!),
            ],

            // 4. Các nút hành động
            const SizedBox(height: 16),
            _ActionButtons(inProgress: story.inProgress),
          ],
        ),
      ),
    );
  }
}

class _PageProgressTrack extends StatelessWidget {
  const _PageProgressTrack({required this.lastPage, required this.totalPages});

  final int lastPage;
  final int totalPages;

  static const double _frogSize = 34;
  static const double _frogHeight = _frogSize * 1.135;
  static const double _trackHeight = 10;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final primary = Theme.of(context).colorScheme.primary;
    final clampedPage = lastPage.clamp(1, totalPages);
    final labelStyle = Theme.of(context).textTheme.labelMedium?.copyWith(
      fontWeight: FontWeight.w700,
      color: tt.muted,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final rawX = (clampedPage - 0.5) / totalPages * width - 17;
              final maxLeft = (width - _frogSize).clamp(0.0, double.infinity);
              final frogLeft = rawX.clamp(0.0, maxLeft);

              return SizedBox(
                height: _frogHeight + 4 + _trackHeight,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: frogLeft,
                      top: 0,
                      child: const TtFrog(size: _frogSize),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Row(
                        children: List.generate(totalPages, (index) {
                          final isCompleted = index < clampedPage - 1;
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: index == totalPages - 1 ? 0 : 2,
                              ),
                              child: Container(
                                height: _trackHeight,
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? primary
                                      : primary.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'Trang $clampedPage/$totalPages',
          style: labelStyle,
          maxLines: 1,
          softWrap: false,
        ),
      ],
    );
  }
}

class _CompletionBar extends StatelessWidget {
  const _CompletionBar({required this.percent});

  final int percent;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final p = percent.clamp(0, 100);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final label = p == 100 ? '⭐ Hoàn thành 100%' : 'Hoàn thành $p%';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: p.toDouble()),
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 800),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) {
            final factor = (value / 100).clamp(0.0, 1.0);
            return Container(
              height: 14,
              decoration: BoxDecoration(
                color: tt.line2.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(7),
              ),
              clipBehavior: Clip.antiAlias,
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: factor,
                  heightFactor: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: tt.gold,
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(color: tt.goldDeep, width: 1),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.right,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: tt.text,
          ),
        ),
      ],
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({required this.inProgress});

  final bool inProgress;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    // Chữ sẫm trên nền vàng để đảm bảo độ tương phản ở cả light/dark theme.
    final goldForeground = TtColors.light.text;

    if (!inProgress) {
      return KidBtn3D(
        label: 'Đọc truyện',
        icon: Icons.play_arrow_rounded,
        color: tt.gold,
        foregroundColor: goldForeground,
        expand: true,
        onPressed: () => Navigator.pop(context, KidStoryChoice.continueReading),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final restartBtn = KidBtn3D(
          label: 'Đọc từ đầu',
          icon: Icons.replay,
          color: tt.sky,
          foregroundColor: Colors.white,
          expand: true,
          onPressed: () => Navigator.pop(context, KidStoryChoice.fromStart),
        );
        final continueBtn = KidBtn3D(
          label: 'Đọc tiếp',
          icon: Icons.play_arrow_rounded,
          color: tt.gold,
          foregroundColor: goldForeground,
          expand: true,
          onPressed: () =>
              Navigator.pop(context, KidStoryChoice.continueReading),
        );

        if (constraints.maxWidth < 300) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              continueBtn,
              const SizedBox(height: 12),
              restartBtn,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: restartBtn),
            const SizedBox(width: 12),
            Expanded(child: continueBtn),
          ],
        );
      },
    );
  }
}
