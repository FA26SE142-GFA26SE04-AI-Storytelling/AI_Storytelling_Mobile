import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../interaction/kid_stage_widgets.dart';
import 'kid_reader_pages.dart';

/// Đoạn đang đọc trong chữ của trang: [start, end) và mốc thời gian từng chữ (JSON, có thể null).
typedef CaptionSegment = ({int id, int start, int end, String? timings});

/// Phụ đề ở đáy tranh của chế độ "Cả trang" (như KidCaptionStage của web): chia chữ của trang
/// thành khúc ngắn; đang đọc thì hiện khúc đang đọc và tô vàng chữ đang đọc, không thì bé chạm để
/// sang khúc kế, hết khúc thì sang trang kế.
class KidCaptionStage extends StatefulWidget {
  const KidCaptionStage({
    super.key,
    required this.text,
    this.segment,
    this.playing = false,
    this.position,
    this.duration,
    this.onNextPage,
  });

  final String text;

  /// Đoạn đang đọc (null khi chưa/không đọc).
  final CaptionSegment? segment;

  /// Giọng kể đang phát đoạn [segment].
  final bool playing;

  /// Vị trí phát của đoạn hiện tại.
  final Stream<Duration>? position;

  /// Độ dài đoạn đang phát, để ước lượng khi đoạn không có mốc thời gian.
  final Duration? Function()? duration;

  final VoidCallback? onNextPage;

  @override
  State<KidCaptionStage> createState() => _KidCaptionStageState();
}

class _KidCaptionStageState extends State<KidCaptionStage> {
  List<CaptionChunk> _chunks = const [];
  List<({String word, double start})> _timings = const [];
  int _maxLen = -1;
  int _manual = 0;
  int _lastActive = 0;

  @override
  void initState() {
    super.initState();
    _timings = parseWordTimings(widget.segment?.timings);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final maxLen = _isPhone(context) ? 60 : 90;
    if (maxLen != _maxLen) {
      _maxLen = maxLen;
      _rechunk(initial: _chunks.isEmpty);
    }
  }

  @override
  void didUpdateWidget(KidCaptionStage old) {
    super.didUpdateWidget(old);
    if (old.text != widget.text) _rechunk(initial: true);
    final seg = widget.segment;
    if (seg?.id != old.segment?.id) {
      _timings = parseWordTimings(seg?.timings);
      // Đoạn mới bắt đầu thì về khúc đầu của đoạn đó.
      if (seg != null) _manual = _clamp(chunkAt(_chunks, seg.start));
    }
    // Dừng phát: giữ nguyên khúc đang hiện để bé chạm sang khúc kế từ đó.
    if (old.playing && !widget.playing) _manual = _lastActive;
  }

  static bool _isPhone(BuildContext c) => MediaQuery.sizeOf(c).shortestSide < 600;

  int _clamp(int i) => i < 0 ? 0 : (i >= _chunks.length ? _chunks.length - 1 : i);

  void _rechunk({required bool initial}) {
    _chunks = splitCaptionChunks(widget.text, maxLen: _maxLen);
    final seg = widget.segment;
    _manual = initial
        ? (seg != null ? _clamp(chunkAt(_chunks, seg.start)) : 0)
        : _clamp(_manual);
  }

  void _advance() {
    if (_manual < _chunks.length - 1) {
      setState(() => _manual++);
    } else {
      widget.onNextPage?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_chunks.isEmpty) return const SizedBox.shrink();
    final playing = widget.playing && widget.segment != null;
    if (playing && widget.position != null) {
      return StreamBuilder<Duration>(
        stream: widget.position,
        builder: (context, snap) =>
            _body(context, playing, snap.data ?? Duration.zero),
      );
    }
    return _body(context, playing, null);
  }

  Widget _body(BuildContext context, bool playing, Duration? pos) {
    final tt = context.tt;
    final phone = _isPhone(context);
    final noMotion = MediaQuery.disableAnimationsOf(context);
    final seg = widget.segment;

    var active = _manual;
    int? readStart;
    int? readEnd;
    if (playing && seg != null) {
      final len = seg.end - seg.start;
      var offset = seg.start;
      final seconds = (pos ?? Duration.zero).inMilliseconds / 1000;
      if (_timings.isNotEmpty) {
        final segText = widget.text.substring(seg.start, seg.end);
        final lit = litEndAt(segText, _timings, seconds);
        if (lit > 0) {
          offset = seg.start + lit - 1;
          readEnd = seg.start + lit;
          readStart = seg.start + segText.lastIndexOf(RegExp(r'\s'), lit - 1) + 1;
        }
      } else {
        final total = widget.duration?.call();
        if (pos != null && total != null && total.inMilliseconds > 0 && len > 0) {
          final ratio = (pos.inMilliseconds / total.inMilliseconds).clamp(0.0, 1.0);
          offset = seg.start + (ratio * (len - 1)).floor();
        }
      }
      active = chunkAt(_chunks, offset);
    }
    active = _clamp(active);
    _lastActive = active;
    final chunk = _chunks[active];

    final base = TextStyle(
      fontFamily: 'Baloo2',
      fontWeight: FontWeight.w600,
      fontSize: phone ? 17 : 22,
      height: phone ? 1.35 : 1.4,
      color: Colors.white,
      shadows: [
        Shadow(
          color: Colors.black.withValues(alpha: 0.5),
          blurRadius: 4,
          offset: const Offset(0, 1),
        ),
      ],
    );
    final dim = base.copyWith(color: Colors.white.withValues(alpha: 0.55));
    final reading = base.copyWith(color: tt.gold, fontWeight: FontWeight.w800);

    TextSpan span(int from, int to, TextStyle style) => TextSpan(
      text: widget.text.substring(from, to),
      style: style,
    );
    final InlineSpan content;
    if (readStart == null || readEnd == null) {
      content = span(chunk.start, chunk.end, base);
    } else {
      final rs = readStart.clamp(chunk.start, chunk.end);
      final re = readEnd.clamp(rs, chunk.end);
      content = TextSpan(
        children: [
          if (rs > chunk.start) span(chunk.start, rs, base),
          if (re > rs) span(rs, re, reading),
          if (chunk.end > re) span(re, chunk.end, dim),
        ],
      );
    }

    return FractionallySizedBox(
      widthFactor: phone ? 0.7 : 0.8,
      child: GestureDetector(
        // Đang phát thì không nhận chạm để chạm tranh còn ẩn/hiện thanh.
        onTap: playing ? null : _advance,
        child: Semantics(
          button: !playing,
          hint: 'Chạm để xem đoạn kế',
          child: AnimatedSwitcher(
            duration: noMotion ? Duration.zero : const Duration(milliseconds: 200),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0, 8 / 60),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: Container(
              key: ValueKey(active),
              padding: EdgeInsets.symmetric(
                horizontal: phone ? 14 : 18,
                vertical: phone ? 8 : 12,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text.rich(
                content,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
