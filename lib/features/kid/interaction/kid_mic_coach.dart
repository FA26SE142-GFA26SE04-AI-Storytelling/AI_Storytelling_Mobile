import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../core/widgets/tt_toast.dart';
import '../../../models/child_read_aloud_dto.dart';
import '../reader/kid_read_aloud_ranges.dart';
import 'kid_stage_widgets.dart';

/// Ghi âm WAV 16 kHz cho mic của tương tác; tách ra để test thay bằng bản giả.
class KidMicRecorder {
  final AudioRecorder _recorder = AudioRecorder();
  String? _path;

  /// null: bắt đầu được; khác null: câu báo cho bé vì sao chưa ghi được.
  Future<String?> start() async {
    if (kIsWeb) return 'Máy này chưa hỗ trợ ghi âm.';
    try {
      if (!await _recorder.isEncoderSupported(AudioEncoder.wav)) return 'Thiết bị này chưa ghi âm được.';
      if (!await _recorder.hasPermission()) return 'Em cần cho phép dùng micro để nói nhé.';
      final dir = await getTemporaryDirectory();
      _path = '${dir.path}/interaction_${DateTime.now().millisecondsSinceEpoch}.wav';
      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.wav, sampleRate: 16000, numChannels: 1),
        path: _path!,
      );
      return null;
    } catch (_) {
      return 'Có lỗi khi bật ghi âm. Em thử lại nhé.';
    }
  }

  Future<String?> stop() async {
    try {
      return await _recorder.stop() ?? _path;
    } catch (_) {
      return null;
    }
  }

  Future<void> cancel() async {
    try {
      await _recorder.cancel();
    } catch (_) {}
  }

  void delete(String? path) {
    if (path == null) return;
    try {
      final f = File(path);
      if (f.existsSync()) f.deleteSync();
    } catch (_) {}
  }

  void dispose() {
    _recorder.dispose().ignore();
  }
}

/// Khối mic chấm mềm: bé nhấn mic nói theo; từ rõ xanh, từ chưa rõ vàng; được đọc lại tối đa [maxRetries] lần; luôn có Bỏ qua.
class KidMicCoach extends StatefulWidget {
  const KidMicCoach({
    super.key,
    required this.recorder,
    required this.onSend,
    required this.onFinished,
    required this.onPlayModel,
    required this.onStopAudio,
    this.text,
    this.maxRetries = 2,
    this.onUnclear,
    this.onPraise,
  });

  final KidMicRecorder recorder;
  /// Câu bé cần đọc; null thì hiện chữ Backend chấm (vd. âm của chữ cái).
  final String? text;
  final int maxRetries;
  final Future<ReadAloudResult> Function(String filePath) onSend;
  /// tried = bé đã đọc ít nhất một lần; false khi bấm Bỏ qua.
  final void Function(bool tried) onFinished;
  /// Nghe mẫu; null khi không có audio mẫu.
  final VoidCallback? onPlayModel;
  final VoidCallback onStopAudio;
  /// Phát "mình nghe chưa rõ, mình đọc lại nhé" rồi giọng mẫu.
  final VoidCallback? onUnclear;
  /// Lời khen / động viên khi bước đọc kết thúc có đọc (xong rõ, hết lượt đọc lại, hoặc 409 hết lượt chấm); gọi trước [onFinished].
  final void Function(String text)? onPraise;

  @override
  State<KidMicCoach> createState() => _KidMicCoachState();
}

class _KidMicCoachState extends State<KidMicCoach> {
  static const _maxSeconds = 30;
  bool _recording = false, _sending = false, _finished = false;
  int _reads = 0;
  ReadAloudResult? _result;
  Timer? _timer;

  bool get _clear => _result != null && _result!.retryCount == 0 && _result!.skippedCount == 0;
  bool get _canRetry => !_clear && _reads <= widget.maxRetries;

  @override
  void dispose() {
    _timer?.cancel();
    if (_recording) widget.recorder.cancel();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_sending || _finished) return;
    if (_recording) return _stopAndSend();
    widget.onStopAudio();
    final error = await widget.recorder.start();
    if (!mounted) return;
    if (error != null) {
      showTtToast(context, error, type: TtToastType.error);
      return;
    }
    setState(() => _recording = true);
    _timer = Timer(const Duration(seconds: _maxSeconds), _stopAndSend);
  }

  Future<void> _stopAndSend() async {
    if (!_recording) return;
    _timer?.cancel();
    setState(() {
      _recording = false;
      _sending = true;
    });
    final path = await widget.recorder.stop();
    try {
      if (path == null) throw StateError('no audio');
      final r = await widget.onSend(path);
      if (!mounted) return;
      setState(() {
        _result = r;
        _reads++;
      });
      if (_clear || _reads > widget.maxRetries) {
        // Như web (VoiceTry): đọc rõ thì khen theo lời Backend; hết lượt đọc lại thì động viên.
        final message = r.message.trim();
        widget.onPraise?.call(_clear ? (message.isNotEmpty ? message : 'Em đọc hay quá!') : 'Em cố gắng lắm!');
        _finish(true);
      } else {
        widget.onUnclear?.call();
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.statusCode == 409) {
        // Hết lượt chấm (LISTENING_VOICE_RETRY_LIMIT): động viên rồi kết thúc bước, tính là đã thử.
        widget.onPraise?.call('Em cố gắng lắm!');
        _finish(true);
      } else if (e.statusCode == 403) {
        // Bố mẹ tắt đọc to giữa chừng: bỏ qua bước nói.
        showTtToast(context, 'Bố mẹ đang tắt đọc to.', type: TtToastType.info);
        _finish(false);
      } else {
        showTtToast(context, 'Mình chưa nghe được, em nói lại nhé.', type: TtToastType.error);
      }
    } catch (_) {
      if (mounted) showTtToast(context, 'Mình chưa nghe được, em nói lại nhé.', type: TtToastType.error);
    } finally {
      widget.recorder.delete(path);
      if (mounted) setState(() => _sending = false);
    }
  }

  void _finish(bool tried) {
    if (_finished) return;
    _timer?.cancel();
    if (_recording) widget.recorder.cancel();
    setState(() {
      _finished = true;
      _recording = false;
    });
    if (!tried) widget.onStopAudio();
    widget.onFinished(tried);
  }

  List<InlineSpan> _spans(TtColors tt) {
    final res = _result;
    final text = widget.text ?? '';
    if (res == null) return [TextSpan(text: text)];
    if (text.isEmpty) {
      return [
        for (final w in res.words) ...[TextSpan(text: w.text, style: readAloudStyle(w.status, tt)), const TextSpan(text: ' ')],
      ];
    }
    final spans = <InlineSpan>[];
    var pos = 0;
    for (final r in readAloudWordRanges(text, res.words)) {
      if (r.start > pos) spans.add(TextSpan(text: text.substring(pos, r.start)));
      spans.add(TextSpan(text: text.substring(r.start, r.end), style: readAloudStyle(r.status, tt)));
      pos = r.end;
    }
    if (pos < text.length) spans.add(TextSpan(text: text.substring(pos)));
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    // Câu mẫu đã hiện ở thân; khối mic chỉ hiện chữ xanh/vàng sau khi chấm.
    final hasText = _result != null;
    final label = _recording ? 'Dừng' : _sending ? 'Đang nghe' : _result == null ? 'Nói' : 'Nói lại';
    return KidPanel(
      borderColor: _clear ? tt.okInk : tt.gold,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        if (hasText) ...[
          Text.rich(TextSpan(children: _spans(tt)), textAlign: TextAlign.center, style: KidStageText.big(tt)),
          const SizedBox(height: 14),
        ],
        if (!_finished)
          Wrap(spacing: 12, runSpacing: 12, alignment: WrapAlignment.center, children: [
            if (widget.onPlayModel != null)
              KidBtn3D(
                label: 'Nghe mẫu', icon: Icons.volume_up_rounded, color: tt.sky,
                onPressed: _recording || _sending ? null : widget.onPlayModel,
              ),
            KidBtn3D(
              label: label,
              icon: _recording ? Icons.stop_rounded : Icons.mic_rounded,
              color: _recording ? tt.rose : tt.gold,
              foregroundColor: TtColors.light.inkWarm,
              onPressed: _sending || (_result != null && !_canRetry) ? null : _toggle,
            ).animate(target: _recording ? 1 : 0, onPlay: (c) => c.repeat(reverse: true))
                .scale(begin: const Offset(1, 1), end: const Offset(1.06, 1.06), duration: 600.ms),
            KidBtn3D(
              label: 'Bỏ qua', icon: Icons.skip_next_rounded, color: tt.surface2,
              foregroundColor: tt.text,
              onPressed: _sending ? null : () => _finish(_reads > 0),
            ),
          ]),
      ]),
    );
  }
}
