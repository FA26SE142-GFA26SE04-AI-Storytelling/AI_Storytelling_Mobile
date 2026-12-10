import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/tt_colors.dart';
import '../theme/tt_radius.dart';

/// Các loại thông báo toast trong ứng dụng.
enum TtToastType { success, error, info }

/// Toast đang hiện (mỗi lúc chỉ một).
OverlayEntry? _current;

/// Hiển thị thông báo dạng toast ở cạnh dưới màn hình.
/// Vẽ trên overlay gốc nên nổi trên cả popup / bottom sheet đang mở (form sửa), và nằm trên bàn phím.
void showTtToast(
  BuildContext context,
  String message, {
  TtToastType type = TtToastType.info,
  /// Khoảng cách từ đáy màn hình, dùng để toast nằm trên thanh đáy.
  double bottomOffset = 16,
}) {
  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;
  if (_current?.mounted ?? false) _current!.remove();
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _TtToast(
      message: message,
      type: type,
      bottomOffset: bottomOffset,
      duration: Duration(seconds: type == TtToastType.error ? 4 : 3),
      onDone: () {
        if (_current == entry) _current = null;
        if (entry.mounted) entry.remove();
      },
    ),
  );
  _current = entry;
  overlay.insert(entry);
}

class _TtToast extends StatefulWidget {
  const _TtToast({
    required this.message,
    required this.type,
    required this.bottomOffset,
    required this.duration,
    required this.onDone,
  });

  final String message;
  final TtToastType type;
  final double bottomOffset;
  final Duration duration;
  final VoidCallback onDone;

  @override
  State<_TtToast> createState() => _TtToastState();
}

class _TtToastState extends State<_TtToast> with SingleTickerProviderStateMixin {
  // Hiện/ẩn là hiệu ứng ngắn, thời gian chờ ở giữa là hẹn giờ (như SnackBar) để pumpAndSettle không chạy hết toast.
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 200))
    ..addStatusListener((s) {
      if (s == AnimationStatus.dismissed) widget.onDone();
    })
    ..forward();
  late final Timer _hide = Timer(widget.duration, () {
    if (mounted) _c.reverse();
  });

  @override
  void initState() {
    super.initState();
    _hide; // bắt đầu đếm
  }

  @override
  void dispose() {
    _hide.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final (Color accent, IconData icon) = switch (widget.type) {
      TtToastType.success => (tt.primary, Icons.check_circle_rounded),
      TtToastType.error => (tt.danger, Icons.error_rounded),
      TtToastType.info => (tt.okInk, Icons.info_rounded),
    };
    final mq = MediaQuery.of(context);
    return Positioned(
      left: 16,
      right: 16,
      // Bàn phím đang mở (form) thì nằm ngay trên bàn phím.
      bottom: widget.bottomOffset + mq.viewInsets.bottom + mq.padding.bottom,
      child: IgnorePointer(
        child: FadeTransition(
          opacity: _c,
          child: Semantics(
            liveRegion: true,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: tt.panel,
                  borderRadius: BorderRadius.circular(TtRadius.lg),
                  border: Border.all(color: accent, width: 1.5),
                  boxShadow: [
                    BoxShadow(color: tt.shadow.withValues(alpha: 0.12), blurRadius: 10, offset: const Offset(0, 4)),
                  ],
                ),
                child: Row(children: [
                  Icon(icon, size: 22, color: accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.message,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: tt.text),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
