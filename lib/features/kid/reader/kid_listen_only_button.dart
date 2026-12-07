import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';

/// Nút "Chỉ nghe" trên thanh trên màn đọc: bật thì truyện không dừng lại hỏi tương tác.
/// Bật = nền vàng + viền vàng đậm; màn hẹp chỉ hiện icon (có tooltip) để không tràn thanh.
class KidListenOnlyButton extends StatelessWidget {
  const KidListenOnlyButton({
    super.key,
    required this.on,
    required this.onPressed,
    this.showLabel = true,
  });

  final bool on;
  final VoidCallback onPressed;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final ink = on ? tt.goldDeep : tt.muted;
    return Tooltip(
      message: on ? 'Tắt chỉ nghe' : 'Chỉ nghe truyện, không dừng lại chơi',
      child: Semantics(
        button: true,
        toggled: on,
        label: 'Chỉ nghe',
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            padding: EdgeInsets.symmetric(horizontal: showLabel ? 10 : 8),
            decoration: BoxDecoration(
              color: on ? tt.gold.withValues(alpha: 0.35) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: on ? tt.goldDeep : tt.line2, width: 2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.headset_rounded, size: 20, color: ink),
                if (showLabel) ...[
                  const SizedBox(width: 4),
                  Text(
                    'Chỉ nghe',
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                      color: ink,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
