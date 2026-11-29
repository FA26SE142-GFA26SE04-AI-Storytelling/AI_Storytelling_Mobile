import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// Dải cuối sân khấu: lời phản hồi (xanh khi đúng, vàng nhẹ khi gợi ý; không bao giờ "sai")
/// và nút Bỏ qua (khi chưa xong) / Đọc tiếp (khi xong).
class KidInteractionFeedbackBar extends StatelessWidget {
  const KidInteractionFeedbackBar({
    super.key,
    required this.note,
    required this.tone,
    required this.done,
    required this.onSkip,
    required this.onContinue,
  });

  final String? note;
  final KidNoteTone tone;
  final bool done;
  final VoidCallback onSkip;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final ok = tone == KidNoteTone.ok;
    final (IconData icon, Color ink) = switch (tone) {
      KidNoteTone.ok => (Icons.check_circle_rounded, tt.okInk),
      KidNoteTone.star => (Icons.star_rounded, tt.goldDeep),
      KidNoteTone.hint => (Icons.lightbulb_rounded, tt.goldDeep),
    };
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: tt.panel.withValues(alpha: 0.94),
          border: Border(top: BorderSide(color: tt.gold, width: 3)),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (note != null)
            Container(
              key: ValueKey('note-$note-$tone'),
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: (ok ? tt.okInk : tt.gold).withValues(alpha: ok ? 0.14 : 0.22),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: ok ? tt.okInk : tt.gold, width: 2),
              ),
              child: Row(children: [
                Icon(icon, size: 30, color: ink),
                const SizedBox(width: 10),
                Expanded(child: Text(note!, style: KidStageText.card(tt))),
              ]),
            ).animate().fadeIn(duration: 250.ms).slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),
          Row(children: [
            if (!done)
              Expanded(
                child: KidBtn3D(
                  label: 'Bỏ qua', icon: Icons.skip_next_rounded, color: tt.surface2,
                  foregroundColor: tt.text, expand: true, big: true, onPressed: onSkip,
                ),
              ),
            if (done)
              Expanded(
                child: KidBtn3D(
                  label: 'Đọc tiếp', icon: Icons.arrow_forward_rounded, color: tt.primary,
                  expand: true, big: true, onPressed: onContinue,
                ).animate().fadeIn(duration: 250.ms).scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),
              ),
          ]),
        ]),
      ),
    );
  }
}
