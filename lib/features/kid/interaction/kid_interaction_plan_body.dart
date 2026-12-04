import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_slot_board.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

/// ProblemPlan (tuổi 10): thẻ "Vấn đề", hàng ô "Bước 1 → Bước 2 → …" (điện thoại xếp dọc) và khay thẻ; xếp liền từ
/// Bước 1, số bước thuộc allowedPlanLengths thì bấm Xong. Chưa hợp lý: thẻ khó làm viền vàng đậm, ô từ chỗ lệch viền
/// vàng "Xem lại thứ tự" (không chữ "sai"); đổi bất cứ gì thì dấu biến mất. Xong thì hiện ưu điểm / hạn chế từng bước.
class KidInteractionPlanBody extends StatefulWidget {
  const KidInteractionPlanBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionPlanBody> createState() => _KidInteractionPlanBodyState();
}

class _KidInteractionPlanBodyState extends State<KidInteractionPlanBody> {
  late final KidSlots _slots = KidSlots(_s.interaction.planSlots ?? 0);
  // Dấu của lần chấm gần nhất (chỉ giữ tới khi bé đổi thứ tự).
  int? _diverge;
  Set<int> _hard = const {};

  KidStage get _s => widget.stage;
  bool get _busy => _s.busy || _s.done;
  List<InteractionOption> get _cards => _s.interaction.planCards ?? const [];

  int get _count {
    final i = _slots.slots.indexOf(null);
    return i < 0 ? _slots.slots.length : i;
  }

  bool get _canSend =>
      (_s.interaction.allowedPlanLengths ?? const <int>[]).contains(_count) && _slots.slots.skip(_count).every((e) => e == null) && !_busy;

  void _changed() => setState(() {
    _diverge = null;
    _hard = const {};
  });

  Future<void> _send() async {
    final r = await _s.submit(
      ListeningAttemptRequest(placements: [
        for (var i = 0; i < _count; i++) InteractionPlacement(edgeIndex: 0, cardOptionId: _slots.slots[i]!, slotKey: 'slot:${i + 1}'),
      ]),
      then: (r) => [
        for (var i = 0; i < (r.planSteps?.length ?? 0); i++) ...[
          ('plan_pos_$i', r.planSteps![i].positiveAudioUrl),
          ('plan_lim_$i', r.planSteps![i].limitationAudioUrl),
        ],
      ],
    );
    if (r == null || !mounted) return;
    setState(() {
      if (r.revealed) _slots.fill(r.modelPlanOptionIds ?? const []);
      _diverge = r.canRetry ? r.firstDivergence : null;
      _hard = r.canRetry ? (r.infeasibleOptionIds ?? const <int>[]).toSet() : const {};
    });
  }

  Widget _card(InteractionOption c, KidCardTone tone) {
    final tt = context.tt;
    final hard = _hard.contains(c.id);
    final deco = hard
        ? BoxDecoration(
            color: tt.gold.withValues(alpha: 0.28),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: tt.goldDeep, width: 4),
          )
        : kidCardDecoration(tt, tone, radius: 16, world: KidWorldScope.of(context));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: deco,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(c.text, textAlign: TextAlign.center, style: KidStageText.card(tt).copyWith(fontSize: 17)),
        if (hard) ...[
          const SizedBox(height: 4),
          Text('Khó làm được', textAlign: TextAlign.center, style: KidStageText.card(tt).copyWith(fontSize: 14, color: tt.goldDeep)),
        ],
      ]),
    );
  }

  Widget _slot(int i, Map<int, InteractionOption> byId, TtColors tt) {
    final id = _slots.slots[i];
    final card = byId[id];
    final off = _diverge != null && i >= _diverge! && id != null;
    final arm = _slots.selected != null && id == null;
    return KidDropSlot<int>(
      onAccept: _busy ? null : (v) { _slots.place(i, v); _changed(); },
      onTap: _busy || (id == null && _slots.selected == null) ? null : () { _slots.tapSlot(i); _changed(); },
      builder: (context, hovering) => AnimatedContainer(
        duration: 200.ms,
        constraints: const BoxConstraints(minHeight: 84),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (hovering || arm || off ? tt.gold : tt.surface2).withValues(alpha: hovering ? 0.4 : off || arm ? 0.2 : 0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _s.done && id != null ? tt.okInk : hovering || off ? tt.goldDeep : tt.gold, width: off ? 3.5 : 3),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('Bước ${i + 1}', textAlign: TextAlign.center, style: KidStageText.card(tt).copyWith(fontSize: 16, color: tt.goldDeep, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          if (card == null)
            Icon(Icons.add_rounded, color: tt.goldDeep.withValues(alpha: 0.5), size: 30)
          else
            KidDragCard<int>(
              data: card.id,
              enabled: !_busy,
              child: _card(card, _s.done ? KidCardTone.ok : KidCardTone.selected)
                  .animate(key: ValueKey(card.id)).scale(begin: const Offset(0.85, 0.85), duration: 200.ms),
            ),
          if (off && i == _diverge) ...[
            const SizedBox(height: 4),
            Text('Xem lại thứ tự', textAlign: TextAlign.center, style: KidStageText.card(tt).copyWith(fontSize: 14, color: tt.goldDeep)),
          ],
        ]),
      ),
    );
  }

  Widget _steps(List<ListeningPlanStep> steps, Map<int, InteractionOption> byId, TtColors tt) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (var i = 0; i < steps.length; i++) ...[
        const SizedBox(height: 14),
        Text('Bước ${i + 1}: ${byId[steps[i].optionId]?.text ?? ''}', style: KidStageText.card(tt).copyWith(fontWeight: FontWeight.w800)),
        if (steps[i].positive.trim().isNotEmpty) ...[
          const SizedBox(height: 8),
          KidExplainPanel(
            text: steps[i].positive.trim(), icon: Icons.thumb_up_rounded, color: tt.okInk,
            onListen: (steps[i].positiveAudioUrl ?? '').isEmpty ? null : () => _s.playUrl(steps[i].positiveAudioUrl, 'plan_pos_$i'),
          ),
        ],
        if (steps[i].limitation.trim().isNotEmpty) ...[
          const SizedBox(height: 8),
          KidExplainPanel(
            text: steps[i].limitation.trim(),
            onListen: (steps[i].limitationAudioUrl ?? '').isEmpty ? null : () => _s.playUrl(steps[i].limitationAudioUrl, 'plan_lim_$i'),
          ),
        ],
      ],
    ],
  );

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = _s.interaction;
    final prompt = (it.prompt ?? '').trim();
    final byId = {for (final c in _cards) c.id: c};
    final wide = MediaQuery.sizeOf(context).width >= 680 && _slots.slots.length <= 4;
    final pool = [for (final c in _cards) if (!_slots.placed(c.id)) c];
    final steps = (_s.busy ? null : _s.result)?.planSteps ?? const <ListeningPlanStep>[];
    final arrow = Icon(wide ? Icons.arrow_forward_rounded : Icons.arrow_downward_rounded, color: tt.goldDeep, size: 26);
    final slots = [for (var i = 0; i < _slots.slots.length; i++) _slot(i, byId, tt)];

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (prompt.isNotEmpty) ...[
        KidPanel(
          borderColor: tt.goldDeep,
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Icon(Icons.extension_rounded, color: tt.goldDeep, size: 30),
            const SizedBox(width: 10),
            Expanded(child: KidKaraokeText(
              text: prompt, active: _s.playingKey == 'prompt', position: _s.position,
              timings: it.audioWordTimings['prompt'], textAlign: TextAlign.start, style: KidStageText.card(tt),
            )),
            if ((it.audioUrls['prompt'] ?? '').isNotEmpty)
              KidSpeakerButton(onPressed: () => _s.playUrl(it.audioUrls['prompt'], 'prompt'), tooltip: 'Nghe vấn đề', size: 44),
          ]),
        ),
        const SizedBox(height: 14),
      ],
      if (wide)
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (var i = 0; i < slots.length; i++) ...[
            if (i > 0) Padding(padding: const EdgeInsets.only(top: 40, left: 2, right: 2), child: arrow),
            Expanded(child: slots[i]),
          ],
        ])
      else
        for (var i = 0; i < slots.length; i++) ...[
          if (i > 0) Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Center(child: arrow)),
          slots[i],
        ],
      if (pool.isNotEmpty) ...[
        const SizedBox(height: 16),
        Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: [
          for (final c in pool)
            KidDragCard<int>(
              data: c.id,
              enabled: !_busy,
              onTap: () { _slots.tapCard(c.id); _changed(); },
              child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 300), child: _card(c, _slots.selected == c.id ? KidCardTone.selected : KidCardTone.idle)),
            ),
        ]),
      ],
      if (!_s.done) ...[
        const SizedBox(height: 16),
        Center(child: KidBtn3D(label: 'Xong', icon: Icons.check_rounded, color: tt.primary, onPressed: _canSend ? _send : null)),
      ],
      if (steps.isNotEmpty) _steps(steps, byId, tt),
    ]);
  }
}
