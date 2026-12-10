import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// Chọn một đáp án: Checkpoint (Literal tuổi 6 có tranh + chọn lại 1 lần), PicturePrediction; tuổi 8 dùng lại
/// với [picture], [above], [below], [bubble], [then] (InferenceQuestion, SceneTitle, ThoughtBubble).
class KidInteractionChoiceBody extends StatefulWidget {
  const KidInteractionChoiceBody({
    super.key, required this.stage, this.picture, this.pictureOverlay, this.above, this.below, this.bubble = false, this.then,
  });
  final KidStage stage;
  /// Tranh lớn; null thì Checkpoint Literal dùng tranh của đoạn vừa nghe.
  final String? picture;
  final Widget? pictureOverlay;
  final Widget? above;
  final Widget? below;
  /// ThoughtBubble: thẻ dạng bong bóng suy nghĩ.
  final bool bubble;
  final List<(String, String?)> Function(ListeningAttemptResult r)? then;

  @override
  State<KidInteractionChoiceBody> createState() => _KidInteractionChoiceBodyState();
}

class _KidInteractionChoiceBodyState extends State<KidInteractionChoiceBody> {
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
    final r = await _s.submit(ListeningAttemptRequest(optionId: o.id), then: widget.then);
    // Gửi lỗi: cho chọn lại thẻ đó.
    if (r == null && mounted) setState(() => _tried.remove(o.id));
  }

  @override
  Widget build(BuildContext context) {
    final it = _s.interaction;
    final options = kidShownOptions(it);
    final pictures = it.type == 'PicturePrediction' || options.any((o) => (o.imageUrl ?? '').isNotEmpty);
    final picture = widget.picture ?? (it.kind == 'Literal' ? _s.pictureUrl : null);
    final width = MediaQuery.sizeOf(context).width;
    final short = kidIsShort(context);
    final cols = short && width >= 600 ? options.length.clamp(1, 3) : pictures ? (width >= 700 ? options.length.clamp(2, 3) : 2) : 1;

    Widget card(int i, InteractionOption o) {
      final tone = _s.toneFor(o.id, tried: _tried, last: _last, playing: _s.playingKey == 'opt:${o.id}');
      final happy = o.id == _last && _s.result != null && !_s.busy ? _s.result!.matched != false : null;
      final Widget body = widget.bubble
          ? KidThoughtBubble(label: o.text, tone: tone, onTap: _locked || _tried.contains(o.id) ? null : () => _pick(o))
          : KidChoiceCard(
          label: o.text,
          imageUrl: o.imageUrl,
          showImage: pictures,
          // Điện thoại: tranh lớn phía trên + 2 hàng thẻ hình phải vừa màn, nên hình trong thẻ thấp lại.
          imageHeight: short || kidIsCompact(context) ? 90 : width >= 700 ? 190 : 110,
          tone: tone,
          onTap: _locked || _tried.contains(o.id) ? null : () => _pick(o),
            );
      return kidReact(
        body,
        happy: happy,
        nonce: _s.tries,
      ).animate().fadeIn(delay: (i * 80).ms, duration: 300.ms).slideY(begin: 0.15, end: 0);
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (picture != null) ...[KidStagePicture(url: picture, overlay: widget.pictureOverlay), const SizedBox(height: 14)],
      if (widget.above != null) ...[widget.above!, const SizedBox(height: 14)],
      if (cols == 1)
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          card(i, options[i]),
        ]
      else
        KidGrid(columns: cols, children: [for (var i = 0; i < options.length; i++) card(i, options[i])]),
      if (widget.below != null) ...[const SizedBox(height: 14), widget.below!],
    ]);
  }
}
