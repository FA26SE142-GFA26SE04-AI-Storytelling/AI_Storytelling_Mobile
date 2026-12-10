import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_slot_board.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// EventOrdering: kéo (hoặc chạm) các thẻ tranh vào ô 1, 2, 3 theo thứ tự xảy ra. Chưa đúng thì thẻ về
/// chỗ cũ để xếp lại (kèm nút nghe lại cảnh); lộ đáp án thì hệ thống xếp mẫu.
class KidInteractionOrderingBody extends StatefulWidget {
  const KidInteractionOrderingBody({super.key, required this.stage, required this.onReplayScene});
  final KidStage stage;
  final void Function(int sceneIndex) onReplayScene;

  @override
  State<KidInteractionOrderingBody> createState() => _KidInteractionOrderingBodyState();
}

class _KidInteractionOrderingBodyState extends State<KidInteractionOrderingBody> {
  late final KidSlots _slots = KidSlots(widget.stage.interaction.options.length);
  KidStage get _s => widget.stage;

  Future<void> _send() async {
    final r = await _s.submit(
      ListeningAttemptRequest(orderedOptionIds: _slots.ids),
      doneWhen: (r) => r.matched == true || r.revealed,
    );
    if (r == null || !mounted) return;
    setState(() {
      if (r.revealed && r.correctOrderOptionIds != null) {
        _slots.fill(r.correctOrderOptionIds!);
      } else if (r.matched != true) {
        _slots.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final options = _s.interaction.options;
    final byId = {for (final o in options) o.id: o};
    final pictures = options.any((o) => (o.imageUrl ?? '').isNotEmpty);
    final r = _s.result;
    final ok = r != null && (r.matched == true || r.revealed);
    final replay = r != null && !ok ? r.replaySceneIndexes.firstOrNull : null;
    // Điện thoại nhỏ để dọc gọn như màn ngang: ô thấp để thấy cả ô lẫn thẻ cùng lúc.
    final short = kidIsShort(context) || kidIsCompact(context);
    final phone = short || MediaQuery.sizeOf(context).width < 700;

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      KidSlotBoard(
        state: _slots,
        pool: [for (final o in options) o.id],
        enabled: !_s.busy && !_s.done,
        columns: pictures ? options.length.clamp(1, 3) : 1,
        slotMinHeight: pictures ? (short ? 110 : phone ? 150 : 200) : (short ? 56 : 72),
        flow: true,
        slotTone: (_) => ok ? KidCardTone.ok : KidCardTone.idle,
        onChanged: () => setState(() {}),
        card: (id, tone) => KidChoiceCard(
          label: byId[id]?.text ?? '',
          imageUrl: byId[id]?.imageUrl,
          showImage: pictures,
          imageHeight: short ? 60 : phone ? 80 : 130,
          labelStyle: phone ? KidStageText.card(tt).copyWith(fontSize: 16) : null,
          tone: tone,
        ),
      ),
      // "Xong" chỉ hiện khi đã xếp đủ: lúc đầu thẻ chờ chiếm chỗ, nút mờ bị đẩy sát/khuất dưới dải "Để sau" ở máy nhỏ.
      if (!_s.done && (replay != null || _slots.full)) ...[
        const SizedBox(height: 16),
        Wrap(spacing: 12, runSpacing: 12, alignment: WrapAlignment.center, children: [
          if (replay != null)
            KidBtn3D(
              label: 'Nghe lại cảnh ${replay + 1}', icon: Icons.replay_rounded, color: tt.sky,
              onPressed: () => widget.onReplayScene(replay),
            ),
          if (_slots.full)
            KidBtn3D(
              label: 'Xong', icon: Icons.check_rounded, color: tt.primary,
              onPressed: _s.busy ? null : _send,
            ).animate().fadeIn(duration: 250.ms).scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),
        ]),
      ],
    ]);
  }
}
