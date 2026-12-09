import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// Dải cuối sân khấu: lời phản hồi (xanh khi đúng, vàng nhẹ khi gợi ý; không bao giờ "sai")
/// và nút Để sau (khi chưa xong) / Đọc tiếp (khi xong).
/// [vertical]: cột bên phải khi điện thoại xoay ngang (màn thấp): ghi chú ở trên, nút dính đáy.
class KidInteractionFeedbackBar extends StatelessWidget {
  const KidInteractionFeedbackBar({
    super.key,
    required this.note,
    required this.tone,
    required this.done,
    required this.onSkip,
    required this.onContinue,
    this.vertical = false,
  });

  final String? note;
  final KidNoteTone tone;
  final bool done;
  final VoidCallback onSkip;
  final VoidCallback onContinue;
  final bool vertical;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final ok = tone == KidNoteTone.ok;
    final (IconData icon, Color ink) = switch (tone) {
      KidNoteTone.ok => (Icons.check_circle_rounded, tt.okInk),
      KidNoteTone.star => (Icons.star_rounded, tt.goldDeep),
      KidNoteTone.hint => (Icons.lightbulb_rounded, tt.goldDeep),
    };
    final noteBox = note == null
        ? null
        : Container(
            key: ValueKey('note-$note-$tone'),
            margin: EdgeInsets.only(bottom: vertical ? 0 : 12),
            padding: EdgeInsets.symmetric(horizontal: vertical ? 10 : 14, vertical: 10),
            decoration: BoxDecoration(
              color: (ok ? tt.okInk : tt.gold).withValues(alpha: ok ? 0.14 : 0.22),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: ok ? tt.okInk : tt.gold, width: 2),
            ),
            child: Row(children: [
              Icon(icon, size: vertical ? 26 : 30, color: ink),
              SizedBox(width: vertical ? 8 : 10),
              Expanded(child: Text(note!, style: KidStageText.card(tt))),
            ]),
          ).animate().fadeIn(duration: 250.ms).slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic);
    final button = done
        ? KidBtn3D(
            label: 'Đọc tiếp', icon: Icons.arrow_forward_rounded, color: tt.primary,
            expand: true, big: true, onPressed: onContinue,
          ).animate().fadeIn(duration: 250.ms).scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1))
        : KidBtn3D(
            label: 'Để sau', icon: Icons.skip_next_rounded, color: tt.surface2,
            foregroundColor: tt.text, expand: true, big: true, onPressed: onSkip,
          );

    if (vertical) {
      return SafeArea(
        left: false,
        top: false,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: tt.panel.withValues(alpha: 0.94),
            border: Border(left: BorderSide(color: tt.gold, width: 3)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(child: noteBox == null ? const SizedBox.shrink() : SingleChildScrollView(child: noteBox)),
            const SizedBox(height: 8),
            button,
          ]),
        ),
      );
    }
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: tt.panel.withValues(alpha: 0.94),
          border: Border(top: BorderSide(color: tt.gold, width: 3)),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          ?noteBox,
          Row(children: [Expanded(child: button)]),
        ]),
      ),
    );
  }
}
