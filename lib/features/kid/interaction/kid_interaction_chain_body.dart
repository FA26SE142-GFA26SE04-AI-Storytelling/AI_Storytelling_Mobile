import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_slot_board.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// ConsequenceChain (tuổi 10): sự kiện mở đầu cố định, rồi 3 ô nối mũi tên xuống để xếp các thẻ "kết quả kéo theo"
/// (kéo, hoặc chạm thẻ rồi chạm ô). Có thẻ gây nhiễu. Ô đúng khoá lại (lần 2 giữ nguyên, nếu không Backend từ chối),
/// ô chưa đúng trống lại; hết lượt thì xếp theo mẫu. Xong thì đọc các câu "vì… nên…" và vì sao các thẻ còn lại không thuộc chuỗi.
class KidInteractionChainBody extends StatefulWidget {
  const KidInteractionChainBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionChainBody> createState() => _KidInteractionChainBodyState();
}

class _KidInteractionChainBodyState extends State<KidInteractionChainBody> {
  late final KidSlots _slots = KidSlots(_s.interaction.slotCount ?? 3);
  final Set<int> _locked = {};

  KidStage get _s => widget.stage;
  bool get _busy => _s.busy || _s.done;
  List<InteractionOption> get _cards => _s.interaction.chainCards ?? const [];

  int _index(String? key) => (int.tryParse((key ?? '').split(':').last) ?? 0) - 1;

  Future<void> _send() async {
    final r = await _s.submit(
      ListeningAttemptRequest(placements: [
        for (var i = 0; i < _slots.slots.length; i++) InteractionPlacement(edgeIndex: 0, cardOptionId: _slots.slots[i]!, slotKey: 'slot:${i + 1}'),
      ]),
      then: (r) => [
        for (final c in r.chainSentences ?? const <ListeningChainSentence>[]) ('chain:${c.effectOptionId}', c.audioUrl),
        for (final d in r.distractorExplanations ?? const <ListeningEditorExplanation>[]) ('why:${d.optionId}', d.audioUrl),
      ],
    );
    if (r == null || !mounted) return;
    setState(() {
      if (r.revealed) {
        _slots.clear();
        for (final p in r.modelPlacements ?? const <ListeningPlacement>[]) {
          final i = _index(p.slotKey);
          if (i >= 0 && i < _slots.slots.length) _slots.slots[i] = p.cardOptionId;
        }
        _locked.addAll(List.generate(_slots.slots.length, (i) => i));
        return;
      }
      for (final l in r.linkResults ?? const <ListeningSlotResult>[]) {
        final i = _index(l.slotKey);
        if (i < 0 || i >= _slots.slots.length) continue;
        if (l.matched) {
          _locked.add(i);
        } else if (r.canRetry) {
          _slots.slots[i] = null;
        }
      }
    });
  }

  Widget _text(String text, TtColors tt, {Color? color}) =>
      Text(text, textAlign: TextAlign.center, style: KidStageText.card(tt).copyWith(color: color));

  Widget _slot(int i, Map<int, InteractionOption> byId, TtColors tt) {
    final id = _slots.slots[i];
    final locked = _locked.contains(i) || (_s.done && id != null);
    final arm = _slots.selected != null && id == null;
    return KidDropSlot<int>(
      onAccept: _busy || locked ? null : (v) { _slots.place(i, v); setState(() {}); },
      onTap: _busy || locked || (id == null && _slots.selected == null) ? null : () { _slots.tapSlot(i); setState(() {}); },
      builder: (context, hovering) => AnimatedContainer(
        duration: 200.ms,
        constraints: const BoxConstraints(minHeight: 76),
        padding: const EdgeInsets.all(8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: (locked ? tt.okInk : hovering || arm ? tt.gold : tt.surface2).withValues(alpha: locked ? 0.16 : hovering ? 0.4 : arm ? 0.2 : 0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: locked ? tt.okInk : hovering ? tt.goldDeep : tt.gold, width: 3),
        ),
        child: id == null
            ? Icon(Icons.add_rounded, color: tt.goldDeep.withValues(alpha: 0.5), size: 32)
            : KidDragCard<int>(
                data: id,
                enabled: !_busy && !locked,
                child: _text(byId[id]?.text ?? '', tt).animate(key: ValueKey(id)).scale(begin: const Offset(0.85, 0.85), duration: 200.ms),
              ),
      ),
    );
  }

  Widget _arrow(TtColors tt) =>
      Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Icon(Icons.arrow_downward_rounded, color: tt.goldDeep, size: 28));

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final byId = {for (final c in _cards) c.id: c};
    final pool = [for (final c in _cards) if (!_slots.placed(c.id)) c];
    final r = _s.busy ? null : _s.result;
    final sentences = r?.chainSentences ?? const <ListeningChainSentence>[];
    final whys = r?.distractorExplanations ?? const <ListeningEditorExplanation>[];
    final start = (_s.interaction.chainStart ?? '').trim();

    final startPanel = KidPanel(
        borderColor: tt.goldDeep,
        padding: const EdgeInsets.all(12),
        child: Row(children: [
          Icon(Icons.flag_rounded, color: tt.goldDeep, size: 30),
          const SizedBox(width: 10),
          Expanded(child: Text(start, style: KidStageText.card(tt))),
        ]),
      );
    final short = kidIsShort(context);

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (short)
        // Xoay ngang: chuỗi xếp ngang (sự kiện đầu → các ô) để khỏi cao.
        Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Expanded(child: startPanel),
          for (var i = 0; i < _slots.slots.length; i++) ...[
            Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Icon(Icons.arrow_forward_rounded, color: tt.goldDeep, size: 26)),
            Expanded(child: _slot(i, byId, tt)),
          ],
        ])
      else ...[
        startPanel,
        for (var i = 0; i < _slots.slots.length; i++) ...[_arrow(tt), _slot(i, byId, tt)],
      ],
      if (pool.isNotEmpty) ...[
        const SizedBox(height: 16),
        Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: [
          for (final c in pool)
            KidDragCard<int>(
              data: c.id,
              enabled: !_busy,
              onTap: () { _slots.tapCard(c.id); setState(() {}); },
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 320),
                child: IntrinsicWidth(child: KidChoiceCard(
                  label: c.text, centered: true, tone: _slots.selected == c.id ? KidCardTone.selected : KidCardTone.idle,
                )),
              ),
            ),
        ]),
      ],
      if (!_s.done) ...[
        const SizedBox(height: 16),
        Center(child: KidBtn3D(label: 'Xong', icon: Icons.check_rounded, color: tt.primary, onPressed: _slots.full && !_busy ? _send : null)),
      ],
      for (final c in sentences) ...[
        const SizedBox(height: 10),
        KidExplainPanel(
          text: c.text, icon: Icons.link_rounded, color: tt.okInk,
          onListen: (c.audioUrl ?? '').isEmpty ? null : () => _s.playUrl(c.audioUrl, 'chain:${c.effectOptionId}'),
        ),
      ],
      if (whys.isNotEmpty) ...[
        const SizedBox(height: 16),
        KidPanel(
          borderColor: tt.gold,
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Vì sao các thẻ còn lại không thuộc chuỗi', style: KidStageText.card(tt).copyWith(fontWeight: FontWeight.w800)),
            for (final d in whys) ...[
              const SizedBox(height: 10),
              Text(byId[d.optionId]?.text ?? '', style: KidStageText.card(tt).copyWith(color: tt.goldDeep, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              KidExplainPanel(
                text: d.text,
                onListen: (d.audioUrl ?? '').isEmpty ? null : () => _s.playUrl(d.audioUrl, 'why:${d.optionId}'),
              ),
            ],
          ]),
        ),
      ],
    ]);
  }
}
