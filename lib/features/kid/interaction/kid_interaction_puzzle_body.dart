import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// LogicPuzzle (tuổi 10): dữ kiện đánh số kèm loa, các đáp án to để chọn;
/// sai lần 1 rung nhẹ và cho chọn lại; sau khi trả lời thì dữ kiện dùng sáng xanh,
/// hiện giải thích và đáp án đúng.
class KidInteractionPuzzleBody extends StatefulWidget {
  const KidInteractionPuzzleBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionPuzzleBody> createState() => _KidInteractionPuzzleBodyState();
}

class _KidInteractionPuzzleBodyState extends State<KidInteractionPuzzleBody> {
  final Set<int> _tried = {};
  int? _last;

  KidStage get _s => widget.stage;
  bool get _locked => _s.busy || _s.done;

  Future<void> _pick(InteractionOption o) async {
    if (_locked || _tried.contains(o.id)) return;
    setState(() {
      _last = o.id;
      _tried.add(o.id);
    });
    final r = await _s.submit(ListeningAttemptRequest(optionId: o.id));
    if (r == null && mounted) {
      setState(() => _tried.remove(o.id));
    }
  }

  KidCardTone _toneFor(InteractionOption o, ListeningAttemptResult? r) {
    if (_s.busy && o.id == _last) return KidCardTone.selected;
    if (r != null) {
      if ((r.revealed || _s.done) && r.correctOptionId == o.id) {
        return KidCardTone.ok;
      }
      if (o.id == _last) {
        if (r.matched == true) return KidCardTone.ok;
        if (r.matched == null) return KidCardTone.star;
        return KidCardTone.dim;
      }
    }
    if (_tried.contains(o.id) || _s.done) return KidCardTone.dim;
    return KidCardTone.idle;
  }

  Widget _buildFact(BuildContext context, int index, InteractionFact fact, bool isUsed) {
    final tt = context.tt;
    final isPlaying = _s.playingKey == 'fact_${fact.id}';
    final hasAudio = (fact.audioUrl ?? '').isNotEmpty;

    return AnimatedContainer(
      duration: 250.ms,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isUsed ? tt.okInk.withValues(alpha: 0.14) : tt.gold.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isUsed ? tt.okInk : tt.gold.withValues(alpha: 0.45),
          width: isUsed ? 2.5 : 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isUsed ? tt.okInk : tt.goldDeep,
              shape: BoxShape.circle,
            ),
            child: Text(
              '${index + 1}',
              style: KidStageText.card(tt).copyWith(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: KidKaraokeText(
              text: fact.text,
              active: isPlaying,
              position: _s.position,
              timings: fact.wordTimings,
              textAlign: TextAlign.start,
              style: KidStageText.card(tt).copyWith(
                fontSize: 16,
                fontWeight: isUsed ? FontWeight.w800 : FontWeight.w700,
              ),
            ),
          ),
          if (hasAudio) ...[
            const SizedBox(width: 8),
            KidSpeakerButton(
              onPressed: () => _s.playUrl(fact.audioUrl, 'fact_${fact.id}'),
              tooltip: 'Nghe dữ kiện',
              size: 38,
            ),
          ],
          if (isUsed) ...[
            const SizedBox(width: 6),
            Icon(Icons.check_circle_rounded, color: tt.okInk, size: 24)
                .animate()
                .scale(duration: 250.ms, curve: Curves.easeOutBack),
          ],
        ],
      ),
    );
  }

  Widget _buildOption(int index, InteractionOption o, ListeningAttemptResult? r, double width) {
    final tone = _toneFor(o, r);
    final happy = o.id == _last && r != null && !_s.busy ? r.matched != false : null;
    final card = KidChoiceCard(
      label: o.text,
      imageUrl: o.imageUrl,
      showImage: (o.imageUrl ?? '').isNotEmpty,
      imageHeight: width >= 700 ? 180 : 120,
      tone: tone,
      onTap: _locked || _tried.contains(o.id) ? null : () => _pick(o),
    );

    return kidReact(
      card,
      happy: happy,
      nonce: _s.tries,
    ).animate().fadeIn(delay: (index * 80).ms, duration: 300.ms).slideY(begin: 0.15, end: 0);
  }

  @override
  Widget build(BuildContext context) {
    final it = _s.interaction;
    final facts = it.facts ?? const <InteractionFact>[];
    final options = it.options;
    final r = _s.busy ? null : _s.result;
    final usedIds = r?.usedFactOptionIds?.toSet() ?? const <int>{};
    final explanation = (r?.explanation ?? '').trim();
    final width = MediaQuery.sizeOf(context).width;
    final cols = width >= 700 && options.length > 2 ? 2 : 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (facts.isNotEmpty) ...[
          for (var i = 0; i < facts.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            _buildFact(context, i, facts[i], usedIds.contains(facts[i].id)),
          ],
          const SizedBox(height: 16),
        ],
        if (cols == 1)
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            _buildOption(i, options[i], r, width),
          ]
        else
          KidGrid(
            columns: cols,
            spacing: 12,
            children: [
              for (var i = 0; i < options.length; i++)
                _buildOption(i, options[i], r, width),
            ],
          ),
        if (explanation.isNotEmpty) ...[
          const SizedBox(height: 16),
          KidExplainPanel(
            text: explanation,
            onListen: (r?.explanationAudioUrl ?? '').isEmpty
                ? null
                : () => _s.playUrl(r!.explanationAudioUrl, 'explanation'),
          ),
        ],
      ],
    );
  }
}
