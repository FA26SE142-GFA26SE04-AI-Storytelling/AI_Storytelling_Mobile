import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../core/widgets/tt_text_field.dart';
import '../../../core/widgets/tt_toast.dart';
import 'kid_mic_coach.dart';
import 'kid_stage_widgets.dart';

/// Câu riêng của bé (CharacterTrial, WhatIf): gõ (tối đa [maxLength]) hoặc nói. Không chấm đúng sai.
class KidFreeAnswer extends StatefulWidget {
  const KidFreeAnswer({
    super.key,
    required this.recorder,
    required this.enabled,
    required this.onText,
    this.onVoice,
    this.maxLength = 100,
  });

  final KidMicRecorder recorder;
  final bool enabled;
  final int maxLength;
  final void Function(String text) onText;
  /// null khi không lưu được giọng nói (thiếu lệnh free-answer).
  final Future<void> Function(String filePath)? onVoice;

  @override
  State<KidFreeAnswer> createState() => _KidFreeAnswerState();
}

class _KidFreeAnswerState extends State<KidFreeAnswer> {
  final _controller = TextEditingController();
  bool _recording = false, _sending = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _timer?.cancel();
    if (_recording) widget.recorder.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _sendText() {
    final raw = _controller.text.trim();
    if (raw.isEmpty || !widget.enabled) return;
    widget.onText(raw.length > widget.maxLength ? raw.substring(0, widget.maxLength) : raw);
  }

  Future<void> _toggleMic() async {
    if (_sending || !widget.enabled) return;
    if (_recording) return _stop();
    final error = await widget.recorder.start();
    if (!mounted) return;
    if (error != null) {
      showTtToast(context, error, type: TtToastType.error);
      return;
    }
    setState(() => _recording = true);
    _timer = Timer(const Duration(seconds: 60), _stop);
  }

  Future<void> _stop() async {
    if (!_recording) return;
    _timer?.cancel();
    setState(() {
      _recording = false;
      _sending = true;
    });
    final path = await widget.recorder.stop();
    try {
      if (path != null) await widget.onVoice!(path);
    } catch (_) {
      if (mounted) showTtToast(context, 'Mình chưa lưu được, em nói lại nhé.', type: TtToastType.error);
    } finally {
      widget.recorder.delete(path);
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final len = _controller.text.trim().length;
    return KidPanel(
      borderColor: tt.gold,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        Row(children: [
          Icon(Icons.chat_bubble_rounded, color: tt.goldDeep),
          const SizedBox(width: 8),
          Expanded(child: Text('Hoặc em nói / gõ ý của mình', style: KidStageText.card(tt).copyWith(fontSize: 18))),
        ]),
        const SizedBox(height: 10),
        TtTextField(
          label: '',
          hint: 'Ý của em…',
          controller: _controller,
          enabled: widget.enabled && !_recording,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _sendText(),
        ),
        if (len > widget.maxLength) ...[
          const SizedBox(height: 4),
          Text('Em viết ngắn lại một chút nhé.', style: KidStageText.card(tt).copyWith(fontSize: 15, color: tt.warnInk)),
        ],
        const SizedBox(height: 10),
        Wrap(spacing: 12, runSpacing: 12, alignment: WrapAlignment.center, children: [
          if (widget.onVoice != null)
            KidBtn3D(
              label: _recording ? 'Dừng' : _sending ? 'Đang lưu' : 'Nói',
              icon: _recording ? Icons.stop_rounded : Icons.mic_rounded,
              color: _recording ? tt.rose : tt.gold,
              foregroundColor: TtColors.light.inkWarm,
              onPressed: widget.enabled && !_sending ? _toggleMic : null,
            ).animate(target: _recording ? 1 : 0, onPlay: (c) => c.repeat(reverse: true))
                .scale(begin: const Offset(1, 1), end: const Offset(1.06, 1.06), duration: 600.ms),
          KidBtn3D(
            label: 'Gửi', icon: Icons.send_rounded, color: tt.primary,
            onPressed: widget.enabled && len > 0 && len <= widget.maxLength && !_recording ? _sendText : null,
          ),
        ]),
      ]),
    );
  }
}
