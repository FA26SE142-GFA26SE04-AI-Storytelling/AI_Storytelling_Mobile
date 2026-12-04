import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

/// CauseEffect (tuổi 8): nối mỗi "chuyện xảy ra" với "vì sao" bằng kéo thẻ lí do vào chuyện, hoặc chạm chuyện rồi
/// chạm lí do (hay ngược lại). Mỗi lần gửi một cặp; cặp đúng sáng xanh, chưa đúng thì thẻ bật lại; hết lượt thì
/// hệ thống nối sẵn. Xong cả 3 thì đọc lại các câu "Vì … nên …". Điện thoại: xếp dọc; máy tính bảng: hai cột.
class KidInteractionCauseEffectBody extends StatefulWidget {
  const KidInteractionCauseEffectBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionCauseEffectBody> createState() => _KidInteractionCauseEffectBodyState();
}

class _KidInteractionCauseEffectBodyState extends State<KidInteractionCauseEffectBody> {
  final Map<int, int> _paired = {};
  final Set<int> _systemPaired = {};
  int? _effect, _cause, _shake;

  KidStage get _s => widget.stage;
  List<InteractionCard> get _effects => _s.interaction.effects ?? const [];
  List<InteractionCard> get _causes => _s.interaction.causes ?? const [];

  Future<void> _pair(int effect, int cause) async {
    if (_s.busy || _s.done || _paired.containsKey(effect)) return;
    setState(() {
      _effect = null;
      _cause = null;
    });
    final r = await _s.submit(
      ListeningAttemptRequest(optionId: effect, targetOptionId: cause),
      doneWhen: (r) => r.completed,
      then: (r) => [for (final c in r.chainSentences ?? const <ListeningChainSentence>[]) ('chain:${c.effectOptionId}', c.audioUrl)],
    );
    if (r == null || !mounted) return;
    setState(() {
      final matchedCause = r.matchedCauseOptionId;
      if (matchedCause != null) {
        _paired[effect] = matchedCause;
        if (r.matched != true) _systemPaired.add(effect);
      }
      _shake = r.canRetry ? effect : null;
    });
  }

  void _tapEffect(int id) {
    if (_paired.containsKey(id)) return;
    if (_cause != null) {
      _pair(id, _cause!);
      return;
    }
    setState(() => _effect = _effect == id ? null : id);
  }

  void _tapCause(InteractionCard c) {
    _s.playUrl(c.audioUrl);
    if (_effect != null) {
      _pair(_effect!, c.id);
      return;
    }
    setState(() => _cause = _cause == c.id ? null : c.id);
  }

  Widget _effectRow(InteractionCard e, TtColors tt) {
    final cause = _causes.where((c) => c.id == _paired[e.id]).firstOrNull;
    final tone = cause != null ? KidCardTone.ok : _effect == e.id ? KidCardTone.selected : KidCardTone.idle;
    return kidReact(
      KidDropSlot<int>(
        onAccept: _s.busy || cause != null ? null : (c) => _pair(e.id, c),
        onTap: () => _tapEffect(e.id),
        builder: (context, hovering) => AnimatedContainer(
          duration: 200.ms,
          padding: const EdgeInsets.all(12),
          decoration: kidCardDecoration(tt, hovering ? KidCardTone.selected : tone, world: KidWorldScope.of(context)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(e.text, style: KidStageText.card(tt)),
            const SizedBox(height: 8),
            Container(
              constraints: const BoxConstraints(minHeight: 48),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: (cause == null ? tt.gold : tt.okInk).withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: cause == null ? tt.gold : tt.okInk, width: 2),
              ),
              child: Row(children: [
                Icon(Icons.link_rounded, color: cause == null ? tt.goldDeep : tt.okInk),
                const SizedBox(width: 8),
                Expanded(
                  child: cause == null
                      ? Text('Vì sao?', style: KidStageText.card(tt).copyWith(color: tt.goldDeep))
                      : Text(cause.text, style: KidStageText.card(tt).copyWith(fontSize: 18))
                          .animate().fadeIn(duration: 300.ms).slideX(begin: 0.2, end: 0),
                ),
              ]),
            ),
          ]),
        ),
      ),
      happy: _shake == e.id && !_s.busy ? false : cause != null && !_systemPaired.contains(e.id) && _s.result?.optionId == e.id ? true : null,
      nonce: _s.tries,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final used = _paired.values.toSet();
    final free = [for (final c in _causes) if (!used.contains(c.id)) c];
    final effects = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final e in _effects) ...[_effectRow(e, tt), const SizedBox(height: 12)],
    ]);
    final causes = Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: [
      for (final c in free)
        KidDragCard<int>(
          data: c.id,
          enabled: !_s.busy && !_s.done,
          onTap: () => _tapCause(c),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: IntrinsicWidth(
              child: KidChoiceCard(
                label: c.text,
                leading: Icon(Icons.help_rounded, color: tt.goldDeep),
                tone: _cause == c.id ? KidCardTone.selected : KidCardTone.idle,
              ),
            ),
          ),
        ),
    ]);
    final chain = _s.result?.chainSentences ?? const <ListeningChainSentence>[];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      LayoutBuilder(builder: (context, c) => c.maxWidth >= 680
          ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: effects),
              const SizedBox(width: 16),
              Expanded(child: causes),
            ])
          : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [effects, const SizedBox(height: 4), causes])),
      for (final c in chain) ...[
        const SizedBox(height: 10),
        KidExplainPanel(
          text: c.text,
          icon: Icons.link_rounded,
          color: tt.okInk,
          onListen: c.audioUrl == null ? null : () => _s.playUrl(c.audioUrl, 'chain:${c.effectOptionId}'),
        ),
      ],
    ]);
  }
}
