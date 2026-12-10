import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/kid_metrics.dart';
import '../../core/widgets/tt_button.dart';

/// Nút quay lại chung cho mọi màn của bé (một kiểu để bé quen): tròn 64, mũi tên, về màn trước hoặc sảnh.
class KidBackButton extends StatelessWidget {
  const KidBackButton({super.key, this.onPressed});

  /// Mặc định: quay lại màn trước, không có thì về sảnh.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => TtIconButton(
    size: kKidMinTap,
    icon: Icons.arrow_back_rounded,
    tooltip: 'Quay lại',
    onPressed: onPressed ?? () => context.canPop() ? context.pop() : context.go('/kid'),
  );
}
