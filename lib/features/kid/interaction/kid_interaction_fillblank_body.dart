import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../core/widgets/tt_text_field.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// FillBlank (truyện cũ): nghe câu rồi gõ chữ còn thiếu.
class KidInteractionFillBlankBody extends StatefulWidget {
  const KidInteractionFillBlankBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionFillBlankBody> createState() => _KidInteractionFillBlankBodyState();
}

class _KidInteractionFillBlankBodyState extends State<KidInteractionFillBlankBody> {
  final _controller = TextEditingController();

  KidStage get _s => widget.stage;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final raw = _controller.text.trim();
    final text = raw.length > 100 ? raw.substring(0, 100) : raw;
    if (text.isEmpty || _s.busy || _s.result != null) return;
    _s.submit(ListeningAttemptRequest(answer: text));
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = _s.interaction;
    final masked = it.maskedSentence?.trim() ?? '';
    final hint = it.hint?.trim() ?? '';
    final audio = _s.urls['text'];
    final r = _s.result;
    final suggested = r?.suggestedAnswer?.trim() ?? '';
    final canSend = _controller.text.trim().isNotEmpty && !_s.busy && r == null;

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      KidPanel(
        borderColor: r?.matched == true ? tt.okInk : tt.gold,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (masked.isNotEmpty)
            KidKaraokeText(
              text: masked, active: _s.playingKey == 'text', position: _s.position,
              timings: null,
            ),
          if (audio != null && audio.isNotEmpty) ...[
            const SizedBox(height: 12),
            KidBtn3D(label: 'Nghe câu', icon: Icons.volume_up_rounded, color: tt.sky, onPressed: () => _s.playUrl(audio, 'text')),
          ],
          if (hint.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.lightbulb_rounded, color: tt.goldDeep),
              const SizedBox(width: 8),
              Flexible(child: Text(hint, style: KidStageText.card(tt).copyWith(color: tt.muted))),
            ]),
          ],
        ]),
      ).animate().fadeIn(duration: 300.ms),
      const SizedBox(height: 16),
      TtTextField(
        label: '',
        controller: _controller,
        autofocus: r == null,
        enabled: r == null,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _send(),
      ),
      if (suggested.isNotEmpty) ...[
        const SizedBox(height: 12),
        Text('Chữ cần điền là: $suggested', textAlign: TextAlign.center, style: KidStageText.card(tt).copyWith(color: tt.goldDeep)),
      ],
      if (r == null) ...[
        const SizedBox(height: 16),
        KidBtn3D(
          label: 'Xong', icon: Icons.check_rounded, color: tt.primary, expand: true,
          onPressed: canSend ? _send : null,
        ),
      ],
    ]);
  }
}
