import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

/// StoryEditor (tuổi 9): đoạn 5–6 câu; bé chạm để bỏ câu chưa cần, chạm lại để giữ; giữ [keepLimit] câu rồi gửi
/// keptOptionIds. Đúng / hết lượt: đọc đoạn đã biên tập, chỉ câu quan trọng + lí do; thiếu ý chính thì sửa lại 1 lần.
class KidInteractionStoryEditorBody extends StatefulWidget {
  const KidInteractionStoryEditorBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionStoryEditorBody> createState() => _KidInteractionStoryEditorBodyState();
}

class _KidInteractionStoryEditorBodyState extends State<KidInteractionStoryEditorBody> {
  final Set<int> _removed = {};
  KidStage get _s => widget.stage;
  bool get _locked => _s.busy || _s.done;
  List<InteractionOption> get _sentences => _s.interaction.editSentences ?? const [];

  void _send() {
    final kept = [for (final o in _sentences) if (!_removed.contains(o.id)) o.id];
    _s.submit(
      ListeningAttemptRequest(keptOptionIds: kept),
      then: (r) => [for (final u in r.modelSentenceAudioUrls ?? const <String>[]) ('model', u)],
    );
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final r = _s.busy ? null : _s.result;
    final limit = _s.interaction.keepLimit ?? 3;
    final kept = _sentences.length - _removed.length;
    final modelKept = (r?.modelKeptOptionIds ?? const <int>[]).toSet();
    final missing = (r?.missingMainOptionIds ?? const <int>[]).toSet();
    final reasons = {for (final e in r?.explanations ?? const <ListeningEditorExplanation>[]) e.optionId: e};

    Widget row(InteractionOption o) {
      final removed = _removed.contains(o.id);
      // Ý chính bé bỏ sót: viền vàng đậm; câu nên giữ: xanh.
      final tone = missing.contains(o.id) ? KidCardTone.selected
          : modelKept.contains(o.id) ? KidCardTone.ok
          : removed ? KidCardTone.dim : KidCardTone.idle;
      final reason = reasons[o.id];
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        GestureDetector(
          onTap: _locked ? null : () => setState(() => removed ? _removed.remove(o.id) : _removed.add(o.id)),
          child: AnimatedContainer(
            duration: 200.ms,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: kidCardDecoration(tt, tone, radius: 16, world: KidWorldScope.of(context)),
            child: Row(children: [
              Icon(
                removed ? Icons.remove_circle_outline_rounded : Icons.check_circle_outline_rounded,
                color: removed ? tt.muted : tt.okInk,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(o.text, style: KidStageText.card(tt).copyWith(
                  decoration: removed ? TextDecoration.lineThrough : null,
                  color: removed ? tt.muted : tt.text,
                )),
              ),
            ]),
          ),
        ),
        if (reason != null && reason.text.trim().isNotEmpty) ...[
          const SizedBox(height: 6),
          KidExplainPanel(
            text: reason.text,
            onListen: reason.audioUrl == null ? null : () => _s.playUrl(reason.audioUrl, 'reason'),
          ),
        ],
      ]);
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: (kept == limit ? tt.okInk : tt.gold).withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: kept == limit ? tt.okInk : tt.goldDeep, width: 2),
          ),
          child: Text('Giữ $kept / $limit câu', style: KidStageText.card(tt)),
        ).animate(key: ValueKey(kept)).scale(begin: const Offset(0.9, 0.9), duration: 200.ms),
      ),
      const SizedBox(height: 12),
      for (final o in _sentences) ...[row(o), const SizedBox(height: 8)],
      if (!_s.done) ...[
        const SizedBox(height: 8),
        Center(
          child: KidBtn3D(
            label: 'Xong', icon: Icons.check_rounded, color: tt.primary,
            onPressed: !_locked && kept > 0 ? _send : null,
          ),
        ),
      ],
    ]);
  }
}
