import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/theme/tt_radius.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../core/widgets/tt_frog.dart';
import '../../../core/widgets/tt_network_image.dart';
import '../../../models/child_read_aloud_dto.dart';
import '../../../models/child_reading_dto.dart';
import 'kid_read_aloud_ranges.dart';
import 'kid_reader_caption.dart';

/// Candidate match của một từ vựng trong văn bản
class _VocabCandidate {
  const _VocabCandidate({
    required this.start,
    required this.end,
    required this.vocab,
    required this.isWholeWord,
  });

  final int start;
  final int end;
  final ReadingVocabulary vocab;
  final bool isWholeWord;
}

/// Bố cục màn đọc: dọc, ngang điện thoại (tranh trái chữ phải), sách mở (máy tính bảng ngang),
/// cả trang (tranh phủ kín màn, phụ đề ở đáy; chỉ bật tay, không do kích thước màn quyết định).
enum KidReaderLayout { stacked, sideBySide, book, caption }

KidReaderLayout kidReaderLayoutFor(Size size) {
  final landscape = size.width > size.height;
  if (!landscape) return KidReaderLayout.stacked;
  return size.shortestSide >= 600
      ? KidReaderLayout.book
      : KidReaderLayout.sideBySide;
}

/// Widget hiển thị MỘT trang (= một cảnh/scene) của truyện dành cho chế độ đọc của bé.
class KidReaderPage extends StatefulWidget {
  const KidReaderPage({
    super.key,
    required this.scene,
    required this.vocabulary,
    this.activeSegmentId,
    this.highlightActive = true,
    this.aloudSegmentId,
    this.aloudResult,
    this.onAloudHintTap,
    required this.layout,
    this.isNarrating = false,
    this.isAloudBusy = false,
    this.showCaption = true,
    this.captionBottomInset = 16,
    this.positionStream,
    this.segmentDuration,
    this.onNextPage,
    required this.onVocabTap,
  });

  /// Thông tin cảnh truyện đang hiển thị
  final ReadingScene scene;

  /// Danh sách từ vựng của truyện cần tra cứu
  final List<ReadingVocabulary> vocabulary;

  /// Id đoạn đang đọc (được highlight màu vàng nhạt)
  final int? activeSegmentId;

  /// Tô sáng đoạn đang đọc; false khi đoạn không có mốc thời gian từng chữ (như web).
  final bool highlightActive;

  /// Id đoạn đang ghi âm (tô nền vàng như đoạn active)
  final int? aloudSegmentId;

  /// Kết quả đọc to của đoạn văn (tô màu theo trạng thái từng từ)
  final ReadAloudResult? aloudResult;

  /// Callback khi bé chạm vào chữ cần đọc lại để xem gợi ý
  final void Function(String message)? onAloudHintTap;

  /// Bố cục đang dùng
  final KidReaderLayout layout;

  /// Giọng kể đang phát
  final bool isNarrating;

  /// Đang ghi âm hoặc chấm đọc to
  final bool isAloudBusy;

  /// Hiện phụ đề trên tranh (chỉ dùng ở bố cục caption)
  final bool showCaption;

  /// Khoảng cách phụ đề tới đáy (chừa chỗ cho thanh điều khiển đang hiện)
  final double captionBottomInset;

  /// Vị trí phát của đoạn đang đọc (phụ đề đổi khúc theo giọng kể, bố cục caption)
  final Stream<Duration>? positionStream;

  /// Độ dài đoạn đang phát (ước lượng khúc phụ đề khi đoạn không có mốc thời gian)
  final Duration? Function()? segmentDuration;

  /// Bé chạm hết khúc phụ đề cuối thì sang trang kế
  final VoidCallback? onNextPage;

  /// Callback khi bé chạm vào một từ vựng
  final void Function(ReadingVocabulary item) onVocabTap;

  @override
  State<KidReaderPage> createState() => _KidReaderPageState();
}

class _KidReaderPageState extends State<KidReaderPage> {
  final List<TapGestureRecognizer> _recognizers = [];
  final ScrollController _scroll = ScrollController();
  final ValueNotifier<bool> _more = ValueNotifier(false);

  @override
  void dispose() {
    _clearRecognizers();
    _scroll.dispose();
    _more.dispose();
    super.dispose();
  }

  void _clearRecognizers() {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    _recognizers.clear();
  }

  /// Xác định URL tranh vẽ phù hợp cho đoạn đang đọc
  String? _resolveImageUrl() {
    final illustrations = widget.scene.illustrations;
    if (illustrations != null && illustrations.isNotEmpty) {
      if (widget.activeSegmentId != null) {
        final seg = widget.scene.segments
            .where((s) => s.segmentId == widget.activeSegmentId)
            .firstOrNull;
        if (seg != null && seg.startOffset != null) {
          final offset = seg.startOffset!;
          final matched = illustrations.where((ill) {
            return ill.startOffset <= offset && offset < ill.endOffset;
          }).firstOrNull;
          if (matched != null &&
              matched.url != null &&
              matched.url!.isNotEmpty) {
            return matched.url;
          }
        }
      }
      // Nếu không khớp hoặc không có activeSegmentId thì dùng illustration đầu tiên
      final firstUrl = illustrations.first.url;
      if (firstUrl != null && firstUrl.isNotEmpty) {
        return firstUrl;
      }
    }
    return widget.scene.illustrationUrl;
  }

  /// Tìm khoảng offset [start, end) của một đoạn [segmentId] trong [text]
  ({int start, int end})? _segmentRange(String text, int? segmentId) {
    if (segmentId == null || text.isEmpty) return null;

    final segments = widget.scene.segments;
    final seg = segments.where((s) => s.segmentId == segmentId).firstOrNull;
    if (seg == null) return null;

    if (seg.startOffset != null && seg.endOffset != null) {
      final start = seg.startOffset!.clamp(0, text.length);
      final end = seg.endOffset!.clamp(0, text.length);
      if (start < end) {
        return (start: start, end: end);
      }
    }

    // Nếu không có offset: tìm theo nội dung text của segment
    final segText = seg.text.trim();
    if (segText.isEmpty) return null;

    // Duyệt tuần tự theo segmentOrder để khớp đúng vị trí xuất hiện
    final sorted = List<ReadingSegment>.from(segments)
      ..sort((a, b) => a.segmentOrder.compareTo(b.segmentOrder));

    int searchFrom = 0;
    for (final s in sorted) {
      final sText = s.text.trim();
      if (sText.isEmpty) continue;
      final idx = text.indexOf(sText, searchFrom);
      final actualStart = idx != -1 ? idx : text.indexOf(sText);
      if (actualStart != -1) {
        final actualEnd = (actualStart + sText.length).clamp(0, text.length);
        if (s.segmentId == segmentId) {
          return (start: actualStart, end: actualEnd);
        }
        searchFrom = actualEnd;
      }
    }

    final fallbackIdx = text.indexOf(segText);
    if (fallbackIdx != -1) {
      return (
        start: fallbackIdx,
        end: (fallbackIdx + segText.length).clamp(0, text.length),
      );
    }

    return null;
  }

  /// Tìm khoảng offset [start, end) của đoạn đang đọc trong scene.text
  ({int start, int end})? _getActiveRange(String text) {
    if (!widget.highlightActive) return null;
    return _segmentRange(text, widget.activeSegmentId);
  }

  /// Kiểm tra ký tự có phải là chữ cái hoặc số (hỗ trợ Unicode tiếng Việt)
  bool _isWordChar(String char) {
    return RegExp(r'[\p{L}\p{N}]', unicode: true).hasMatch(char);
  }

  /// Kiểm tra vị trí khớp có phải là từ nguyên vẹn hay không
  bool _isWholeWord(String text, int start, int end) {
    if (start > 0) {
      final prev = text.substring(start - 1, start);
      if (_isWordChar(prev)) return false;
    }
    if (end < text.length) {
      final next = text.substring(end, end + 1);
      if (_isWordChar(next)) return false;
    }
    return true;
  }

  /// Chuyển đổi trạng thái và gợi ý đọc to thành thông điệp cho bé
  String? _resolveAloudHintMessage(String status, String? hint) {
    switch (hint) {
      case 'tone':
        return 'Chưa đúng dấu, em thử lại nhé';
      case 'unclear':
        return 'Chưa nghe rõ';
      case 'different':
        return 'Em đọc thành chữ khác';
      default:
        if (status == 'skipped') {
          return 'Em quên đọc chữ này';
        }
        return null;
    }
  }

  /// Xây dựng các TextSpan phân chia theo đoạn active và từ vựng
  List<InlineSpan> _buildTextSpans(BuildContext context, String text) {
    _clearRecognizers();
    if (text.isEmpty) return const [];

    final tt = context.tt;
    final lowerText = text.toLowerCase();
    final allCandidates = <_VocabCandidate>[];

    // Lọc và sắp xếp từ vựng: ưu tiên từ dài trước để tránh khớp chèn từ con
    final validVocab =
        widget.vocabulary.where((v) => v.term.trim().isNotEmpty).toList()..sort(
          (a, b) => b.term.trim().length.compareTo(a.term.trim().length),
        );

    for (final v in validVocab) {
      final term = v.term.trim();
      final lowerTerm = term.toLowerCase();

      int searchIndex = 0;
      while (searchIndex < lowerText.length) {
        final idx = lowerText.indexOf(lowerTerm, searchIndex);
        if (idx == -1) break;
        final end = idx + lowerTerm.length;
        allCandidates.add(
          _VocabCandidate(
            start: idx,
            end: end,
            vocab: v,
            isWholeWord: _isWholeWord(text, idx, end),
          ),
        );
        searchIndex = end;
      }
    }

    // Chọn các khoảng từ vựng không trùng lặp, ưu tiên khớp từ nguyên vẹn
    final occupied = List<bool>.filled(text.length, false);
    final selectedMatches = <_VocabCandidate>[];

    // Lượt 1: Thêm các từ khớp nguyên vẹn
    for (final candidate in allCandidates.where((c) => c.isWholeWord)) {
      bool collides = false;
      for (int i = candidate.start; i < candidate.end; i++) {
        if (occupied[i]) {
          collides = true;
          break;
        }
      }
      if (!collides) {
        for (int i = candidate.start; i < candidate.end; i++) {
          occupied[i] = true;
        }
        selectedMatches.add(candidate);
      }
    }

    // Lượt 2: Với các từ vựng chưa có lần xuất hiện nguyên vẹn nào, chấp nhận match con nếu trống
    final matchedVocabIds = selectedMatches.map((m) => m.vocab.id).toSet();
    for (final candidate in allCandidates.where((c) => !c.isWholeWord)) {
      if (!matchedVocabIds.contains(candidate.vocab.id)) {
        bool collides = false;
        for (int i = candidate.start; i < candidate.end; i++) {
          if (occupied[i]) {
            collides = true;
            break;
          }
        }
        if (!collides) {
          for (int i = candidate.start; i < candidate.end; i++) {
            occupied[i] = true;
          }
          selectedMatches.add(candidate);
          matchedVocabIds.add(candidate.vocab.id);
        }
      }
    }

    // Bản đồ gán từ vựng cho từng ký tự
    final charVocab = List<ReadingVocabulary?>.filled(text.length, null);
    for (final match in selectedMatches) {
      for (int i = match.start; i < match.end; i++) {
        charVocab[i] = match.vocab;
      }
    }

    // Bản đồ gán trạng thái đọc to cho từng ký tự
    final charStatus = List<String?>.filled(text.length, null);
    final charHint = List<String?>.filled(text.length, null);
    if (widget.aloudResult != null) {
      final aloudResult = widget.aloudResult!;
      final r = _segmentRange(text, aloudResult.segmentId);
      if (r != null) {
        final segText = text.substring(r.start, r.end);
        final wordRanges = readAloudWordRanges(segText, aloudResult.words);
        for (final wr in wordRanges) {
          final wordStart = (r.start + wr.start).clamp(0, text.length);
          final wordEnd = (r.start + wr.end).clamp(0, text.length);
          final message = (wr.status == 'retry' || wr.status == 'skipped')
              ? _resolveAloudHintMessage(wr.status, wr.hint)
              : null;
          for (int i = wordStart; i < wordEnd; i++) {
            charStatus[i] = wr.status;
            if (message != null) {
              charHint[i] = message;
            }
          }
        }
      }
    }

    // Xác định đoạn active
    final aloudRange = widget.aloudSegmentId != null
        ? _segmentRange(text, widget.aloudSegmentId)
        : null;
    final activeRange = aloudRange ?? _getActiveRange(text);
    bool isCharActive(int i) {
      if (activeRange == null) return false;
      return i >= activeRange.start && i < activeRange.end;
    }

    // Ghép các ký tự liên tiếp có cùng trạng thái (active, vocab, status đọc to) thành từng TextSpan
    final spans = <InlineSpan>[];
    int start = 0;

    while (start < text.length) {
      final currentActive = isCharActive(start);
      final currentVocab = charVocab[start];
      final currentStatus = charStatus[start];
      final currentHint = charHint[start];

      int end = start + 1;
      while (end < text.length &&
          isCharActive(end) == currentActive &&
          charVocab[end] == currentVocab &&
          charStatus[end] == currentStatus &&
          charHint[end] == currentHint) {
        end++;
      }

      final slice = text.substring(start, end);
      TapGestureRecognizer? recognizer;
      if (currentVocab != null) {
        final item = currentVocab;
        recognizer = TapGestureRecognizer()
          ..onTap = () => widget.onVocabTap(item);
        _recognizers.add(recognizer);
      } else if (currentHint != null && widget.onAloudHintTap != null) {
        final message = currentHint;
        recognizer = TapGestureRecognizer()
          ..onTap = () => widget.onAloudHintTap!(message);
        _recognizers.add(recognizer);
      }

      TextStyle style;
      if (currentStatus != null) {
        final statusStyle = readAloudStyle(currentStatus, tt);
        style = currentVocab != null
            ? statusStyle.copyWith(
                decoration: TextDecoration.underline,
                decorationColor: tt.gold,
                decorationThickness: 2,
              )
            : statusStyle;
      } else {
        style = TextStyle(
          backgroundColor: currentActive
              ? tt.gold.withValues(alpha: 0.25)
              : null,
          decoration: currentVocab != null ? TextDecoration.underline : null,
          decorationColor: currentVocab != null ? tt.gold : null,
          decorationThickness: currentVocab != null ? 2 : null,
          fontWeight: currentVocab != null ? FontWeight.w700 : FontWeight.w400,
        );
      }

      spans.add(TextSpan(text: slice, style: style, recognizer: recognizer));

      start = end;
    }

    return spans;
  }

  Widget _buildImage(BuildContext context, String? imageUrl) {
    final tt = context.tt;
    final borderRadius = BorderRadius.circular(TtRadius.xl);

    return Container(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        border: Border.all(color: tt.line, width: 2),
        boxShadow: [
          BoxShadow(
            color: tt.shadow.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(TtRadius.xl - 2),
        child: AspectRatio(
          // 16:10 như web: tranh truyện thường 16:9 nên ít phần nền mờ thừa hơn 4:3.
          aspectRatio: 16 / 10,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return FadeTransition(opacity: animation, child: child);
            },
            // Hiện trọn tranh, không cắt hai bên; phần thừa là chính tranh làm mờ.
            child: TtWholeImage(key: ValueKey(imageUrl ?? ''), url: imageUrl),
          ),
        ),
      ),
    );
  }

  Widget _buildTextCard(
    BuildContext context,
    List<InlineSpan> spans, {
    bool bare = false,
  }) {
    final tt = context.tt;

    final content = spans.isEmpty
        ? const SizedBox.shrink()
        : Text.rich(
            TextSpan(
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 24,
                height: 1.6,
                color: tt.text,
                fontWeight: FontWeight.w400,
              ),
              children: spans,
            ),
            textAlign: TextAlign.start,
          );

    if (bare) {
      return content;
    }

    return SizedBox(
      width: double.infinity,
      child: KidPanel(
        borderColor: tt.gold,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: content,
      ),
    );
  }

  TtFrogMood _frogMood() {
    if (widget.isAloudBusy) return TtFrogMood.think;
    if (widget.aloudResult != null || widget.isNarrating) {
      return TtFrogMood.happy;
    }
    return TtFrogMood.idle;
  }

  Widget _buildStacked(
    BuildContext context,
    String? imageUrl,
    List<InlineSpan> spans,
  ) {
    // Thanh cuộn luôn hiện + mũi tên ↓ khi còn chữ phía dưới: bé biết phải kéo xuống đọc tiếp.
    final scroll = SingleChildScrollView(
      controller: _scroll,
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildImage(context, imageUrl),
              const SizedBox(height: 16),
              _buildTextCard(context, spans),
            ],
          ),
        ),
      ),
    );
    return _withScrollHint(context, scroll);
  }

  /// Thanh cuộn luôn hiện + dải mờ và mũi tên ↓ (bấm được) khi còn chữ phía dưới.
  /// Mũi tên nằm trên dải mờ nên không che dòng bé đang đọc.
  Widget _withScrollHint(BuildContext context, Widget scroll) {
    final bg = Theme.of(context).scaffoldBackgroundColor;
    return Stack(
      children: [
        NotificationListener<Notification>(
          // Đổi khi dựng xong / đổi cỡ / cuộn: còn chữ phía dưới thì hiện mũi tên.
          onNotification: (n) {
            final m = n is ScrollMetricsNotification
                ? n.metrics
                : n is ScrollNotification
                ? n.metrics
                : null;
            if (m != null) _more.value = m.extentAfter > 24;
            return false;
          },
          child: Scrollbar(
            controller: _scroll,
            thumbVisibility: true,
            thickness: 6,
            radius: const Radius.circular(3),
            child: scroll,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: ValueListenableBuilder<bool>(
            valueListenable: _more,
            builder: (context, more, _) {
              return IgnorePointer(
                ignoring: !more,
                child: AnimatedOpacity(
                  opacity: more ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    height: 64,
                    alignment: Alignment.bottomCenter,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [bg.withValues(alpha: 0), bg],
                      ),
                    ),
                    child: Semantics(
                      button: true,
                      label: 'Kéo xuống đọc tiếp',
                      child: GestureDetector(
                        onTap: () {
                          final p = _scroll.position;
                          _scroll.animateTo(
                            (p.pixels + p.viewportDimension * 0.7).clamp(
                              0.0,
                              p.maxScrollExtent,
                            ),
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeOut,
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: context.tt.gold,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: context.tt.goldDeep,
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.keyboard_double_arrow_down_rounded,
                              color: context.tt.goldDeep,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSideBySide(
    BuildContext context,
    String? imageUrl,
    List<InlineSpan> spans,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Align(
              alignment: Alignment.topCenter,
              child: _buildImage(context, imageUrl),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 6,
            child: _withScrollHint(
              context,
              SingleChildScrollView(
                controller: _scroll,
                child: _buildTextCard(context, spans),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBook(
    BuildContext context,
    String? imageUrl,
    List<InlineSpan> spans,
  ) {
    final tt = context.tt;
    final mood = _frogMood();

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SizedBox(
                width: constraints.maxWidth,
                height: constraints.maxHeight,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: tt.paper,
                        borderRadius: BorderRadius.circular(TtRadius.xl),
                        border: Border.all(color: tt.line, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: tt.shadow.withValues(alpha: 0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(TtRadius.xl - 2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              flex: 1,
                              child: TtWholeImage(
                                key: ValueKey(imageUrl ?? ''),
                                url: imageUrl,
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(width: 2, color: tt.line),
                                Positioned(
                                  top: 0,
                                  bottom: 0,
                                  right: 2,
                                  width: 16,
                                  child: IgnorePointer(
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.centerRight,
                                          end: Alignment.centerLeft,
                                          colors: [
                                            tt.shadow.withValues(alpha: 0.12),
                                            Colors.transparent,
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 0,
                                  bottom: 0,
                                  left: 2,
                                  width: 16,
                                  child: IgnorePointer(
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                          colors: [
                                            tt.shadow.withValues(alpha: 0.12),
                                            Colors.transparent,
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Expanded(
                              flex: 1,
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.all(20),
                                child: _buildTextCard(
                                  context,
                                  spans,
                                  bare: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      // Đứng trong góc sách: đặt ra ngoài mép thì bị PageView cắt mất thân.
                      left: 12,
                      bottom: 12,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, anim) => FadeTransition(
                          opacity: anim,
                          child: ScaleTransition(scale: anim, child: child),
                        ),
                        child: TtFrog(
                          key: ValueKey(mood),
                          mood: mood,
                          size: 80,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  /// Đoạn đang đọc của trang (vị trí trong chữ của trang) cho phụ đề; null khi không có.
  CaptionSegment? _captionSegment() {
    final id = widget.activeSegmentId;
    if (id == null) return null;
    final range = _segmentRange(widget.scene.text, id);
    if (range == null) return null;
    final seg = widget.scene.segments.firstWhere((s) => s.segmentId == id);
    return (
      id: id,
      start: range.start,
      end: range.end,
      timings: seg.wordTimingsJson,
    );
  }

  Widget _buildCaption(BuildContext context, String? imageUrl) {
    final noMotion = MediaQuery.disableAnimationsOf(context);

    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedSwitcher(
          duration: noMotion
              ? Duration.zero
              : const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) =>
              FadeTransition(opacity: animation, child: child),
          child: TtWholeImage(key: ValueKey(imageUrl ?? ''), url: imageUrl),
        ),
        if (widget.showCaption)
          AnimatedPadding(
            duration: noMotion
                ? Duration.zero
                : const Duration(milliseconds: 300),
            padding: EdgeInsets.only(bottom: widget.captionBottomInset),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: KidCaptionStage(
                text: widget.scene.text,
                segment: _captionSegment(),
                playing: widget.isNarrating,
                position: widget.positionStream,
                duration: widget.segmentDuration,
                onNextPage: widget.onNextPage,
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = _resolveImageUrl();
    final spans = _buildTextSpans(context, widget.scene.text);

    switch (widget.layout) {
      case KidReaderLayout.caption:
        return _buildCaption(context, imageUrl);
      case KidReaderLayout.stacked:
        return _buildStacked(context, imageUrl, spans);
      case KidReaderLayout.sideBySide:
        return _buildSideBySide(context, imageUrl, spans);
      case KidReaderLayout.book:
        return _buildBook(context, imageUrl, spans);
    }
  }
}
