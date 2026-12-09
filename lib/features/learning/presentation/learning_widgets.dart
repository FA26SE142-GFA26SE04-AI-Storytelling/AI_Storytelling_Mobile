import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/theme/tt_colors.dart';
import '../../../core/theme/tt_radius.dart';
import '../../../core/widgets/tt_button.dart';
import '../../../core/widgets/tt_frog.dart';
import '../../../core/widgets/tt_network_image.dart';
import '../../../core/widgets/tt_state_views.dart';
import '../../../models/parent_reading_feedback_dto.dart';
import 'learning_providers.dart';

/// Câu lỗi dễ hiểu từ ApiException; lỗi khác dùng câu chung.
String learningErrorText(Object? error) =>
    error is ApiException ? error.message : ApiException.defaultFallbackMessage;

/// Ngày dạng dd/MM/yyyy theo giờ máy.
String learningDate(DateTime? d) {
  if (d == null) return '—';
  final l = d.toLocal();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(l.day)}/${two(l.month)}/${l.year}';
}

/// Ngày dạng dd/MM theo giờ máy (bản ngắn của web); chuỗi ISO sai thì trả '—'.
String learningShortDate(Object? d) {
  final dt = d is DateTime ? d : DateTime.tryParse('$d');
  if (dt == null) return '—';
  final l = dt.toLocal();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(l.day)}/${two(l.month)}';
}

/// Thời lượng đọc thân thiện từ số giây.
String learningDuration(int sec) {
  if (sec < 60) return 'dưới 1 phút';
  if (sec < 3600) {
    final n = sec ~/ 60;
    return '${n < 1 ? 1 : n} phút';
  }
  final h = sec ~/ 3600;
  final m = (sec % 3600) ~/ 60;
  return m == 0 ? '$h giờ' : '$h giờ $m phút';
}

const emotionFace = {
  'Happy': '😄',
  'Funny': '😂',
  'Surprised': '😮',
  'Excited': '😆',
  'Touched': '🥹',
  'Sad': '😢',
  'Scared': '😨',
};

const feelingFace = {
  'VeryLike': '😍',
  'Like': '🙂',
  'Neutral': '😐',
  'Dislike': '🙁',
};

const emotionLabel = {
  'Happy': 'Vui',
  'Funny': 'Buồn cười',
  'Surprised': 'Ngạc nhiên',
  'Excited': 'Hồi hộp',
  'Touched': 'Cảm động',
  'Sad': 'Buồn',
  'Scared': 'Hơi sợ',
};

const feelingLabel = {
  'VeryLike': 'Rất thích',
  'Like': 'Thích',
  'Neutral': 'Bình thường',
  'Dislike': 'Không thích',
};

/// Chip nhỏ có màu; [fill] tô đậm (chip vàng).
class LearningChip extends StatelessWidget {
  const LearningChip({
    super.key,
    required this.label,
    required this.color,
    this.fill,
    this.icon,
  });

  final String label;
  final Color color;
  final Color? fill;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final base = fill ?? color;
    final ink = fill != null ? context.tt.text : color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: base.withValues(alpha: fill != null ? 0.35 : 0.14),
        borderRadius: BorderRadius.circular(TtRadius.sm),
        border: Border.all(color: base.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: ink),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Chip mức thích của một lần đọc; null khi bé chưa chọn.
Widget? feelingChip(BuildContext context, ParentReadingFeedbackItemDto i) {
  if (i.feeling == null) return null;
  return LearningChip(
    label: '${feelingFace[i.feeling] ?? ''} ${i.feelingLabel ?? i.feeling}'
        .trim(),
    color: context.tt.rose,
  );
}

/// Chip điểm câu đố tốt nhất; null khi truyện không có câu đố.
Widget? quizChip(BuildContext context, ParentReadingFeedbackItemDto i) {
  if (i.quizTotalQuestions == 0) return null;
  final tt = context.tt;
  final quiz = i.quizBestPercent?.round();
  if (quiz == null) {
    return LearningChip(label: 'Chưa làm câu đố', color: tt.muted);
  }
  if (quiz >= 80) {
    return LearningChip(
      label: '⭐ Câu đố $quiz%',
      color: tt.goldDeep,
      fill: tt.gold,
    );
  }
  return LearningChip(
    label: 'Câu đố $quiz%',
    color: quiz >= 50 ? tt.okInk : tt.danger,
  );
}

/// Chip cảm xúc, điểm câu đố (và ngày đọc xong nếu [withDate]) của một lần đọc (như web).
List<Widget> feedbackChips(
  BuildContext context,
  ParentReadingFeedbackItemDto i, {
  bool withDate = true,
}) {
  return [
    ?feelingChip(context, i),
    ?quizChip(context, i),
    if (withDate)
      LearningChip(
        label: learningDate(i.completedAt),
        color: context.tt.muted,
        icon: Icons.event_rounded,
      ),
  ];
}

/// Mở bảng trượt từ đáy có tiêu đề nổi bật và nút đóng; [builder] trả nội dung cuộn.
Future<void> showLearningSheet(
  BuildContext context, {
  required String title,
  required Widget Function(ScrollController controller) builder,
  double initialSize = 0.75,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    constraints: const BoxConstraints(maxWidth: 720),
    builder: (sheetContext) {
      final tt = sheetContext.tt;
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: initialSize,
        minChildSize: 0.45,
        maxChildSize: 0.95,
        builder: (_, controller) => Container(
          decoration: BoxDecoration(
            color: tt.panel,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(TtRadius.xl),
            ),
            border: Border.all(color: tt.line2, width: 1.5),
          ),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: tt.line2,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 8, 4),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 24,
                      decoration: BoxDecoration(
                        color: tt.gold,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(sheetContext).textTheme.titleMedium,
                      ),
                    ),
                    TtIconButton(
                      icon: Icons.close_rounded,
                      tooltip: 'Đóng',
                      size: 40,
                      onPressed: () => Navigator.of(sheetContext).pop(),
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: tt.line),
              Expanded(child: builder(controller)),
            ],
          ),
        ),
      );
    },
  );
}

/// Thanh tiến độ ngang (0..100), có thể kèm nhãn bên phải.
class LearningMeter extends StatelessWidget {
  const LearningMeter({
    super.key,
    required this.value,
    this.trailing,
    this.thin = true,
  });

  final double value;
  final String? trailing;
  final bool thin;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: (value / 100).clamp(0.0, 1.0),
              minHeight: thin ? 6 : 12,
              backgroundColor: tt.line.withValues(alpha: .6),
              color: tt.primary,
            ),
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 10),
          Text(
            trailing!,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ],
    );
  }
}

/// Hộp ghi chú ngắn cho câu trạng thái hoặc mục trống dạng chữ.
class LearningNote extends StatelessWidget {
  const LearningNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: tt.surface2.withValues(alpha: .6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: tt.muted),
      ),
    );
  }
}

/// Thẻ một nhóm nội dung: tiêu đề nổi bật, có thể kèm số đếm và nút bên phải.
class LearningSection extends StatelessWidget {
  const LearningSection({
    super.key,
    required this.title,
    required this.child,
    this.count,
    this.trailing,
    this.icon,
    this.featured = false,
  });

  final String title;
  final Widget child;
  final int? count;
  final Widget? trailing;
  final IconData? icon;
  final bool featured;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (icon != null) ...[
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: tt.primary.withValues(alpha: .14),
                ),
                child: Icon(icon, size: 18, color: tt.primaryStrong),
              ),
              const SizedBox(width: 10),
            ],
            // Tiêu đề + số đếm chiếm hết phần còn lại để nút luôn sát mép phải.
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  if (count != null) ...[
                    const SizedBox(width: 8),
                    LearningChip(
                      label: '$count',
                      color: tt.goldDeep,
                      fill: tt.gold,
                    ),
                  ],
                ],
              ),
            ),
            ?trailing,
          ],
        ),
        const SizedBox(height: 12),
        child,
      ],
    );

    if (!featured) return content;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color.alphaBlend(tt.gold.withValues(alpha: .09), tt.surface),
        borderRadius: BorderRadius.circular(TtRadius.lg),
        // Không viền, cùng bóng hai lớp với dải tóm tắt (đồng bộ web).
        boxShadow: [
          BoxShadow(
            color: tt.shadow.withValues(alpha: 0.10),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
          BoxShadow(
            color: tt.shadow.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
            spreadRadius: -16,
          ),
        ],
      ),
      child: content,
    );
  }
}

/// Trạng thái rỗng có ếch, dùng chung cho các tab.
class LearningEmpty extends StatelessWidget {
  const LearningEmpty({
    super.key,
    required this.title,
    this.mood = TtFrogMood.think,
    this.frogSize = 96,
  });

  final String title;
  final TtFrogMood mood;
  final double frogSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TtFrog(mood: mood, size: frogSize),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ],
      ),
    );
  }
}

/// Khung cuộn của một tab: kéo xuống để tải lại, các phần tử hiện dần.
class LearningTabList extends ConsumerWidget {
  const LearningTabList({
    super.key,
    required this.onRefresh,
    required this.children,
  });

  final Future<void> Function() onRefresh;
  final List<Widget> children;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RefreshIndicator(
      onRefresh: () {
        // Kéo tải lại thì lấy lại cả ảnh bìa (link ký sẵn có hạn).
        ref.invalidate(storyCoverProvider);
        return onRefresh();
      },
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        itemCount: children.length,
        separatorBuilder: (ctx, _) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Divider(
            height: 1,
            thickness: 1,
            color: ctx.tt.line.withValues(alpha: .7),
          ),
        ),
        itemBuilder: (_, i) => children[i]
            .animate(delay: (40 * (i < 6 ? i : 6)).ms)
            .fadeIn(duration: 280.ms)
            .slideY(begin: 0.05, end: 0, duration: 280.ms),
      ),
    );
  }
}

/// Khung xương khi tab đang tải.
List<Widget> learningSkeleton({int count = 3, double height = 110}) => [
  for (var i = 0; i < count; i++)
    TtSkeleton(
      height: height,
      radius: const BorderRadius.all(Radius.circular(TtRadius.lg)),
    ),
];

/// Trạng thái lỗi + thử lại cho cả tab.
Widget learningError(
  Object? error,
  VoidCallback onRetry, {
  String title = 'Chưa tải được dữ liệu',
}) => TtErrorState(
  title: title,
  message: learningErrorText(error),
  onRetry: onRetry,
);

/// Lỗi gọn trong một thẻ (Tổng quan) kèm nút thử lại.
class LearningInlineError extends StatelessWidget {
  const LearningInlineError({
    super.key,
    required this.error,
    required this.onRetry,
  });

  final Object? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Row(
      children: [
        Icon(Icons.error_outline_rounded, size: 20, color: tt.danger),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            learningErrorText(error),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: tt.danger),
          ),
        ),
        const SizedBox(width: 8),
        TtIconButton(
          icon: Icons.refresh_rounded,
          tooltip: 'Thử lại',
          size: 40,
          onPressed: onRetry,
        ),
      ],
    );
  }
}

/// Bìa truyện lấy từ GET /Story/{id}; chưa có thì hiện bìa mặc định.
class StoryCover extends ConsumerWidget {
  const StoryCover({
    super.key,
    required this.storyId,
    this.width = 48,
    this.height = 64,
  });

  final int storyId;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final url = ref.watch(storyCoverProvider(storyId)).value;
    return TtNetworkImage(
      url: url,
      width: width,
      height: height,
      radius: const BorderRadius.all(Radius.circular(TtRadius.sm)),
    );
  }
}

/// Phần tử cuối danh sách: tự tải trang kế khi cuộn tới, lỗi thì hiện nút thử lại.
class LoadMoreTile extends StatefulWidget {
  const LoadMoreTile({super.key, required this.onLoadMore});

  final Future<void> Function() onLoadMore;

  @override
  State<LoadMoreTile> createState() => _LoadMoreTileState();
}

class _LoadMoreTileState extends State<LoadMoreTile> {
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    if (!mounted) return;
    setState(() => _failed = false);
    try {
      await widget.onLoadMore();
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _failed
          ? IconButton(
              tooltip: 'Tải thêm',
              onPressed: _load,
              icon: Icon(Icons.refresh_rounded, color: context.tt.danger),
            )
          : const SizedBox.square(
              dimension: 28,
              child: CircularProgressIndicator(strokeWidth: 3),
            ),
    );
  }
}

/// Ô số liệu trong dải tóm tắt; [alert] tô vàng khi có việc cần bố mẹ xem.
class LearningStatTile extends StatelessWidget {
  const LearningStatTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
    this.alert = false,
    this.footer,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  final bool alert;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final radius = BorderRadius.circular(14);
    final content = Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: tt.goldDeep),
          const SizedBox(height: 6),
          Text(value, maxLines: 1, style: textTheme.headlineMedium),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleSmall?.copyWith(color: tt.muted),
          ),
          ?footer,
        ],
      ),
    );
    return Material(
      color: alert
          ? Color.alphaBlend(tt.gold.withValues(alpha: .26), tt.surface)
          : Colors.transparent,
      borderRadius: radius,
      child: onTap != null
          ? InkWell(borderRadius: radius, onTap: onTap, child: content)
          : content,
    );
  }
}

/// Dải tóm tắt số liệu: lưới ô 2 hoặc 4 cột ([columns] ép số cột), có thể kèm nội dung bên dưới.
class LearningSummaryStrip extends StatelessWidget {
  const LearningSummaryStrip({
    super.key,
    required this.tiles,
    this.below = const [],
    this.columns,
  });

  final List<Widget> tiles;
  final List<Widget> below;
  final int? columns;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final grid = LayoutBuilder(
      builder: (context, c) {
        const gap = 8.0;
        final cols = columns ?? (c.maxWidth >= 560 ? 4 : 2);
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [for (final t in tiles) SizedBox(width: w, child: t)],
        );
      },
    );
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tt.surface2.withValues(alpha: .75),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: tt.shadow.withValues(alpha: .10),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
          BoxShadow(
            color: tt.shadow.withValues(alpha: .35),
            blurRadius: 24,
            offset: const Offset(0, 10),
            spreadRadius: -16,
          ),
        ],
      ),
      child: below.isEmpty
          ? grid
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                grid,
                Divider(
                  height: 24,
                  thickness: 1,
                  color: tt.line.withValues(alpha: 0.7),
                ),
                for (var i = 0; i < below.length; i++) ...[
                  if (i > 0) const SizedBox(height: 12),
                  below[i],
                ],
              ],
            ),
    );
  }
}
